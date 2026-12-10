import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../i18n/i18n.dart';

/// Where the Mettafy API lives. Override per build:
///   flutter run -d chrome --dart-define=API_BASE_URL=http://192.168.1.20:8000/api
const apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8000/api',
);

/// Full address of a file the API serves outside /api (e.g. `/media/...`).
/// Absolute URLs (a CDN, Supabase Storage) pass through unchanged.
String mediaUrl(String path) => Uri.parse(apiBaseUrl).resolve(path).toString();

/// A failed call, with a message that is safe to show the person.
class ApiException implements Exception {
  const ApiException(this.status, this.message);

  /// 0 = no connection.
  final int status;
  final String message;

  bool get offline => status == 0;
  bool get unauthorised => status == 401;
  bool get notFound => status == 404;

  @override
  String toString() => 'ApiException($status): $message';
}

/// Keeps the access and refresh tokens on the device.
class TokenStore {
  static const _kAccess = 'mf.access';
  static const _kRefresh = 'mf.refresh';

  String? access;
  String? refresh;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    access = p.getString(_kAccess);
    refresh = p.getString(_kRefresh);
  }

  Future<void> save(String access, String refresh) async {
    this.access = access;
    this.refresh = refresh;
    final p = await SharedPreferences.getInstance();
    await p.setString(_kAccess, access);
    await p.setString(_kRefresh, refresh);
  }

  Future<void> clear() async {
    access = null;
    refresh = null;
    final p = await SharedPreferences.getInstance();
    await p.remove(_kAccess);
    await p.remove(_kRefresh);
  }

  bool get hasSession => refresh != null;
}

/// JSON over HTTP with the bearer token, one silent refresh on 401, and
/// friendly errors. Feature repositories call this; screens never do.
class ApiClient {
  ApiClient({http.Client? client, TokenStore? tokens})
    : _http = client ?? http.Client(),
      tokens = tokens ?? TokenStore();

  final http.Client _http;
  final TokenStore tokens;

  /// Called when the session can't be refreshed (signed out elsewhere,
  /// expired). The session notifier listens and returns to Welcome.
  VoidCallback? onSessionExpired;

  Future<dynamic> get(String path, {Map<String, Object?>? query}) =>
      _send('GET', path, query: query);
  Future<dynamic> post(String path, [Object? body]) =>
      _send('POST', path, body: body);
  Future<dynamic> put(String path, [Object? body]) =>
      _send('PUT', path, body: body);
  Future<dynamic> patch(String path, [Object? body]) =>
      _send('PATCH', path, body: body);
  Future<dynamic> delete(String path) => _send('DELETE', path);

  /// Multipart upload (e.g. a recorded check-in). [fields] are sent as form
  /// fields alongside the file.
  Future<dynamic> postFile(
    String path, {
    required List<int> bytes,
    required String filename,
    String field = 'file',
    Map<String, String> fields = const {},
    bool retried = false,
  }) async {
    final req = http.MultipartRequest('POST', _uri(path, null))
      ..headers['Accept'] = 'application/json'
      ..headers['Accept-Language'] = currentLanguage.code
      ..fields.addAll(fields)
      ..files.add(
        http.MultipartFile.fromBytes(field, bytes, filename: filename),
      );
    if (tokens.access != null) {
      req.headers['Authorization'] = 'Bearer ${tokens.access}';
    }
    http.Response res;
    try {
      res = await http.Response.fromStream(
        await _http.send(req).timeout(const Duration(seconds: 100)),
      );
    } catch (_) {
      throw ApiException(0, l10n.apiOffline);
    }
    if (res.statusCode == 401 &&
        !retried &&
        tokens.refresh != null &&
        await _refresh()) {
      return postFile(
        path,
        bytes: bytes,
        filename: filename,
        field: field,
        fields: fields,
        retried: true,
      );
    }
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return res.bodyBytes.isEmpty
          ? null
          : jsonDecode(utf8.decode(res.bodyBytes));
    }
    throw ApiException(res.statusCode, _message(res));
  }

  Uri _uri(String path, Map<String, Object?>? query) {
    final q = <String, String>{
      for (final e in (query ?? const {}).entries)
        if (e.value != null) e.key: '${e.value}',
    };
    return Uri.parse(
      '$apiBaseUrl$path',
    ).replace(queryParameters: q.isEmpty ? null : q);
  }

  Future<dynamic> _send(
    String method,
    String path, {
    Object? body,
    Map<String, Object?>? query,
    bool retried = false,
  }) async {
    final req = http.Request(method, _uri(path, query))
      ..headers['Accept'] = 'application/json'
      ..headers['Accept-Language'] = currentLanguage.code;
    if (tokens.access != null) {
      req.headers['Authorization'] = 'Bearer ${tokens.access}';
    }
    if (body != null) {
      req.headers['Content-Type'] = 'application/json';
      req.body = jsonEncode(body);
    }
    http.Response res;
    try {
      res = await http.Response.fromStream(
        await _http.send(req).timeout(const Duration(seconds: 100)),
      );
    } on TimeoutException {
      throw ApiException(0, l10n.apiTimeout);
    } catch (_) {
      throw ApiException(0, l10n.apiOffline);
    }

    if (res.statusCode == 401 &&
        !retried &&
        tokens.refresh != null &&
        !path.startsWith('/auth/')) {
      if (await _refresh()) {
        return _send(method, path, body: body, query: query, retried: true);
      }
      await tokens.clear();
      onSessionExpired?.call();
    }
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (res.bodyBytes.isEmpty) return null;
      return jsonDecode(utf8.decode(res.bodyBytes));
    }
    throw ApiException(res.statusCode, _message(res));
  }

  Future<bool> _refresh() async {
    try {
      final res = await _http.post(
        _uri('/auth/refresh', null),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh_token': tokens.refresh}),
      );
      if (res.statusCode != 200) return false;
      final j = jsonDecode(res.body) as Map<String, dynamic>;
      await tokens.save(
        j['access_token'] as String,
        j['refresh_token'] as String,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  static String _message(http.Response res) {
    try {
      final j = jsonDecode(utf8.decode(res.bodyBytes));
      final d = j is Map ? j['detail'] : null;
      if (d is String) return d;
      if (d is List && d.isNotEmpty && d.first is Map) {
        final m = (d.first as Map)['msg'];
        if (m is String) return m.replaceFirst('Value error, ', '');
      }
    } catch (_) {}
    return switch (res.statusCode) {
      403 => l10n.apiForbidden,
      404 => l10n.apiNotFound,
      >= 500 => l10n.apiServerError,
      _ => l10n.apiGenericError,
    };
  }
}
