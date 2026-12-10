import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../api/api_client.dart';
import '../i18n/i18n.dart';

/// Where a consultation call is.
enum CallPhase { check, waiting, connecting, call, ended }

/// Connection quality, as shown on the badge.
enum CallNet { good, weak, reconnecting }

class CallMessage {
  const CallMessage(this.text, {required this.fromMe});
  final String text;
  final bool fromMe;
}

/// One person's side of a live consultation (member or professional).
///
/// Live calls run over the Cloudflare Realtime SFU: the backend
/// (`/care/appointments/{code}/call/*`, app/modules/calls) proxies every
/// signalling step, so this class only ever talks to our API. With no
/// Cloudflare keys on the server (`provider: demo`), or when [demo] is set
/// for design review, the call is simulated and nothing leaves the device.
///
/// Media: one RTCPeerConnection. We publish `audio` + `video` and a `chat`
/// data channel, then subscribe to the other person's. Cloudflare data
/// channels are one-way, so chat uses our outgoing channel to send and the
/// subscribed one to receive. Small control messages on the same channel tell
/// the other side when the camera or microphone is off.
class CallSession extends ChangeNotifier {
  CallSession({
    required this.api,
    required this.code,
    this.demo = false,
    this.initialPhase = CallPhase.check,
  }) : phase = initialPhase;

  final ApiClient api;
  final String code;
  final CallPhase initialPhase;

  /// Simulated call (no server, no media). Set for `?state=` design review,
  /// or after the server answers `provider: demo`.
  bool demo;

  // ── state the screens read ─────────────────────────────────────────────
  CallPhase phase;
  CallNet net = CallNet.good;
  bool mic = true;
  bool cam = true;
  bool cameraFailed = false;
  bool micFailed = false;

  /// The other person is in the call / has their camera on.
  bool peerHere = false;
  bool peerCam = true;
  bool peerMic = true;
  bool peerLeft = false;

  /// A sentence for the person when something went wrong (join refused,
  /// video service unreachable). Cleared on the next attempt.
  String? error;
  Duration elapsed = Duration.zero;
  final messages = <CallMessage>[];

  final local = RTCVideoRenderer();
  final remote = RTCVideoRenderer();
  bool hasLocalVideo = false;
  bool hasRemoteVideo = false;

  // ── internals ──────────────────────────────────────────────────────────
  bool _renderersReady = false;
  bool _disposed = false;
  bool _gone = false; // left or ended: no more server calls
  MediaStream? _stream;
  MediaStream? _remoteStream;
  RTCPeerConnection? _pc;
  RTCRtpSender? _videoSender;
  RTCDataChannel? _out;
  RTCDataChannel? _in;
  List<Map<String, dynamic>> _iceServers = const [];
  int _subscribedVersion = 0;
  bool _chatSubscribed = false;
  int _restarts = 0;
  Timer? _clock;
  Timer? _poll;
  Timer? _stats;
  Timer? _demoStep;
  Future<void> _queue = Future.value();
  _StatsSample? _lastStats;

  String get _base => '/care/appointments/$code/call';

  void _set(VoidCallback f) {
    if (_disposed) return;
    f();
    notifyListeners();
  }

  Future<void> _ensureRenderers() async {
    if (_renderersReady) return;
    _renderersReady = true;
    await local.initialize();
    await remote.initialize();
  }

  /// Runs signalling steps one at a time: the SFU wants each offer/answer
  /// finished before the next change.
  Future<T> _serial<T>(Future<T> Function() step) {
    final c = Completer<T>();
    _queue = _queue.then((_) async {
      try {
        c.complete(await step());
      } catch (e, s) {
        c.completeError(e, s);
      }
    });
    return c.future;
  }

  // ── devices ─────────────────────────────────────────────────────────────

  /// Opens the camera and microphone for the preview. Falls back to audio
  /// only when the camera can't be opened.
  Future<void> preview() async {
    if (demo || _stream != null) return;
    await _ensureRenderers();
    try {
      _stream = await navigator.mediaDevices.getUserMedia({
        'audio': {'echoCancellation': true, 'noiseSuppression': true},
        'video': {
          'facingMode': 'user',
          'width': {'ideal': 1280},
          'height': {'ideal': 720},
        },
      });
      cameraFailed = false;
    } catch (_) {
      try {
        _stream = await navigator.mediaDevices.getUserMedia({
          'audio': true,
          'video': false,
        });
        cameraFailed = true;
        cam = false;
      } catch (_) {
        micFailed = true;
        cameraFailed = true;
        cam = false;
      }
    }
    if (_disposed) return _stopStream();
    local.srcObject = _stream;
    hasLocalVideo = _stream?.getVideoTracks().isNotEmpty ?? false;
    _set(() {});
  }

  /// Tries the camera again after the person fixed it.
  Future<void> retryCamera() async {
    if (demo) {
      _set(() {
        cameraFailed = false;
        cam = true;
      });
      return;
    }
    await _stopStream();
    micFailed = false;
    cam = true;
    await preview();
  }

  Future<void> _stopStream() async {
    for (final t in _stream?.getTracks() ?? const <MediaStreamTrack>[]) {
      await t.stop();
    }
    await _stream?.dispose();
    _stream = null;
    if (_renderersReady) local.srcObject = null;
    hasLocalVideo = false;
  }

  void toggleMic() {
    mic = !mic;
    for (final t in _stream?.getAudioTracks() ?? const <MediaStreamTrack>[]) {
      t.enabled = mic;
    }
    _sendState();
    _set(() {});
  }

  void toggleCam() => setCam(!cam);

  /// Camera off stops sending video altogether (helps a weak connection).
  Future<void> setCam(bool on) async {
    if (on && cameraFailed) return;
    cam = on;
    final track = _stream?.getVideoTracks().firstOrNull;
    if (track != null) {
      track.enabled = on;
      await _videoSender?.replaceTrack(on ? track : null);
    }
    _sendState();
    _set(() {});
  }

  // ── joining ─────────────────────────────────────────────────────────────

  /// Joins the call: the waiting room until the other person is connected.
  Future<void> join() async {
    _set(() {
      error = null;
      peerLeft = false;
      phase = CallPhase.waiting;
    });
    if (demo) {
      _demoJoin();
      return;
    }
    try {
      final j = await api.post('$_base/join') as Map<String, dynamic>;
      if (j['provider'] == 'demo') {
        demo = true;
        await _stopStream();
        _demoJoin();
        return;
      }
      _iceServers = [
        for (final s in (j['ice_servers'] as List? ?? const []))
          Map<String, dynamic>.from(s as Map),
      ];
      await preview();
      if (micFailed) {
        throw ApiException(0, l10n.callMicUnavailable);
      }
      await _serial(_connect);
      _startPolling();
    } on ApiException catch (e) {
      await _teardownPc();
      _set(() {
        error = e.message;
        phase = initialPhase == CallPhase.check
            ? CallPhase.check
            : CallPhase.waiting;
      });
    } catch (_) {
      await _teardownPc();
      _set(() {
        error = l10n.callStartFailed;
        phase = initialPhase == CallPhase.check
            ? CallPhase.check
            : CallPhase.waiting;
      });
    }
  }

  Future<void> _connect() async {
    final pc = await createPeerConnection({
      'iceServers': _iceServers,
      'bundlePolicy': 'max-bundle',
      'sdpSemantics': 'unified-plan',
    });
    _pc = pc;
    _subscribedVersion = 0;
    _chatSubscribed = false;
    pc.onIceConnectionState = _onIce;
    pc.onTrack = _onTrack;

    final stream = _stream!;
    final audio = stream.getAudioTracks().firstOrNull;
    final video = stream.getVideoTracks().firstOrNull;
    if (audio != null) {
      await pc.addTransceiver(
        track: audio,
        kind: RTCRtpMediaType.RTCRtpMediaTypeAudio,
        init: RTCRtpTransceiverInit(
          direction: TransceiverDirection.SendOnly,
          streams: [stream],
        ),
      );
    }
    if (video != null) {
      final tr = await pc.addTransceiver(
        track: video,
        kind: RTCRtpMediaType.RTCRtpMediaTypeVideo,
        init: RTCRtpTransceiverInit(
          direction: TransceiverDirection.SendOnly,
          streams: [stream],
        ),
      );
      _videoSender = tr.sender;
      if (!cam) await _videoSender!.replaceTrack(null);
    }

    final offer = await pc.createOffer();
    await pc.setLocalDescription(offer);
    final pub =
        await api.post('$_base/publish', {
              'sdp': offer.sdp,
              'tracks': [
                for (final m in _mids(offer.sdp ?? ''))
                  {'mid': m.mid, 'kind': m.kind},
              ],
            })
            as Map<String, dynamic>;
    await pc.setRemoteDescription(
      RTCSessionDescription(pub['sdp'] as String, 'answer'),
    );

    // Chat: add the data-channel transport, then our outgoing channel.
    final est = await api.post('$_base/channel/establish') as Map;
    await _answer(est['sdp'] as String);
    final ch = await api.post('$_base/channel/publish') as Map;
    _out = await pc.createDataChannel(
      'chat',
      RTCDataChannelInit()
        ..negotiated = true
        ..id = (ch['id'] as num).toInt(),
    );
    _out!.onDataChannelState = (s) {
      if (s == RTCDataChannelState.RTCDataChannelOpen) _sendState();
    };
  }

  /// Applies an offer from the SFU and sends back our answer.
  Future<void> _answer(String sdp) async {
    final pc = _pc!;
    await pc.setRemoteDescription(RTCSessionDescription(sdp, 'offer'));
    final answer = await pc.createAnswer();
    await pc.setLocalDescription(answer);
    await api.put('$_base/renegotiate', {'sdp': answer.sdp});
  }

  // ── the other person ────────────────────────────────────────────────────

  void _startPolling() {
    _poll?.cancel();
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => _checkPeer());
    _checkPeer();
    _stats?.cancel();
    _stats = Timer.periodic(const Duration(seconds: 4), (_) => _sampleStats());
  }

  bool _checking = false;

  Future<void> _checkPeer() async {
    if (_checking || _gone || _pc == null) return;
    _checking = true;
    try {
      final p = await api.get('$_base/peer') as Map<String, dynamic>;
      if (p['ended'] == true) {
        await _finish();
        return;
      }
      final version = (p['version'] as num?)?.toInt() ?? 0;
      if (p['published'] == true && version != _subscribedVersion) {
        await _serial(() => _subscribe(version));
      }
      if (p['chat'] == true && !_chatSubscribed) {
        await _serial(_subscribeChat);
      }
      final left = p['left'] == true;
      if (left != peerLeft || (left && phase == CallPhase.call)) {
        _set(() {
          peerLeft = left;
          if (left) {
            peerHere = false;
            hasRemoteVideo = false;
            phase = CallPhase.waiting;
          }
        });
      }
    } on ApiException catch (_) {
      // A missed poll is fine; the next one catches up.
    } finally {
      _checking = false;
    }
  }

  Future<void> _subscribe(int version) async {
    if (_pc == null) return;
    _set(() {
      if (phase == CallPhase.waiting) phase = CallPhase.connecting;
    });
    final s = await api.post('$_base/subscribe') as Map<String, dynamic>;
    if (s['renegotiate'] == true && s['sdp'] != null) {
      await _answer(s['sdp'] as String);
    }
    _subscribedVersion = version;
    _chatSubscribed = false; // a new version publishes a new channel
    _set(() {
      peerHere = true;
      peerLeft = false;
      phase = CallPhase.call;
    });
    _startClock();
  }

  Future<void> _subscribeChat() async {
    if (_pc == null) return;
    final ch = await api.post('$_base/channel/subscribe') as Map;
    _in = await _pc!.createDataChannel(
      'chat-in',
      RTCDataChannelInit()
        ..negotiated = true
        ..id = (ch['id'] as num).toInt(),
    );
    _in!.onMessage = _onMessage;
    _chatSubscribed = true;
  }

  /// Every incoming track is the other person's (ours are send-only). They
  /// go into one stream so a single renderer plays both audio and video.
  Future<void> _onTrack(RTCTrackEvent e) async {
    final s = _remoteStream ??= await createLocalMediaStream('remote');
    await s.addTrack(e.track);
    remote.srcObject = s;
    _set(() {
      if (e.track.kind == 'video') hasRemoteVideo = true;
    });
  }

  void _onMessage(RTCDataChannelMessage m) {
    if (m.isBinary) return;
    try {
      final j = jsonDecode(m.text) as Map<String, dynamic>;
      switch (j['k']) {
        case 'msg':
          final t = (j['t'] as String? ?? '').trim();
          if (t.isNotEmpty) {
            _set(() => messages.add(CallMessage(t, fromMe: false)));
          }
        case 'state':
          _set(() {
            peerCam = j['cam'] != false;
            peerMic = j['mic'] != false;
          });
      }
    } catch (_) {
      // Ignore anything we don't understand.
    }
  }

  void _sendState() {
    final ch = _out;
    if (ch == null || ch.state != RTCDataChannelState.RTCDataChannelOpen) {
      return;
    }
    ch.send(
      RTCDataChannelMessage(jsonEncode({'k': 'state', 'mic': mic, 'cam': cam})),
    );
  }

  /// Sends a chat message. Messages go only to the other person and are
  /// never stored.
  bool send(String text) {
    final t = text.trim();
    if (t.isEmpty) return false;
    if (!demo) {
      final ch = _out;
      if (ch == null || ch.state != RTCDataChannelState.RTCDataChannelOpen) {
        return false;
      }
      ch.send(RTCDataChannelMessage(jsonEncode({'k': 'msg', 't': t})));
    }
    _set(() => messages.add(CallMessage(t, fromMe: true)));
    return true;
  }

  // ── connection quality ──────────────────────────────────────────────────

  void _onIce(RTCIceConnectionState s) {
    switch (s) {
      case RTCIceConnectionState.RTCIceConnectionStateDisconnected:
        _set(() => net = CallNet.reconnecting);
      case RTCIceConnectionState.RTCIceConnectionStateConnected:
      case RTCIceConnectionState.RTCIceConnectionStateCompleted:
        _restarts = 0;
        _set(() {
          if (net == CallNet.reconnecting) net = CallNet.good;
        });
      case RTCIceConnectionState.RTCIceConnectionStateFailed:
        _set(() => net = CallNet.reconnecting);
        _rejoin();
      default:
        break;
    }
  }

  /// The connection failed: start a fresh one (the other side sees a new
  /// version and subscribes again).
  Future<void> _rejoin() async {
    if (_gone || _restarts >= 3) {
      if (!_gone) {
        _set(() => error = l10n.callConnectionLost);
      }
      return;
    }
    _restarts++;
    await _teardownPc();
    try {
      final j = await api.post('$_base/join') as Map<String, dynamic>;
      _iceServers = [
        for (final s in (j['ice_servers'] as List? ?? const []))
          Map<String, dynamic>.from(s as Map),
      ];
      await _serial(_connect);
    } on ApiException catch (e) {
      _set(() => error = e.message);
    }
  }

  Future<void> _sampleStats() async {
    final pc = _pc;
    if (pc == null || phase != CallPhase.call || net == CallNet.reconnecting) {
      return;
    }
    try {
      double? rtt;
      var lost = 0, received = 0;
      for (final r in await pc.getStats()) {
        final v = r.values;
        if (r.type == 'candidate-pair' &&
            (v['nominated'] == true || v['state'] == 'succeeded')) {
          final x = v['currentRoundTripTime'];
          if (x is num) rtt = x.toDouble();
        } else if (r.type == 'inbound-rtp') {
          lost += (v['packetsLost'] as num?)?.toInt() ?? 0;
          received += (v['packetsReceived'] as num?)?.toInt() ?? 0;
        }
      }
      final prev = _lastStats;
      _lastStats = _StatsSample(lost, received);
      var lossRate = 0.0;
      if (prev != null) {
        final dl = lost - prev.lost, dr = received - prev.received;
        if (dl + dr > 0) lossRate = dl / (dl + dr);
      }
      final weak = (rtt != null && rtt > .45) || lossRate > .08;
      final next = weak ? CallNet.weak : CallNet.good;
      if (next != net) _set(() => net = next);
    } catch (_) {
      // Stats are a hint only.
    }
  }

  void _startClock() {
    if (_clock != null) return;
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      _set(() => elapsed += const Duration(seconds: 1));
    });
  }

  // ── leaving ─────────────────────────────────────────────────────────────

  /// Leaves the call (the appointment stays open until its end time).
  Future<void> leave() async {
    if (_gone) return;
    _gone = true;
    if (!demo) {
      try {
        await api.post('$_base/leave');
      } on ApiException catch (_) {}
    }
    await _shutdown();
    _set(() => phase = CallPhase.ended);
  }

  /// Professional only: ends the call for both people.
  Future<void> end() async {
    if (_gone) return;
    _gone = true;
    if (!demo) {
      try {
        await api.post('$_base/end');
      } on ApiException catch (_) {}
    }
    await _shutdown();
    _set(() => phase = CallPhase.ended);
  }

  /// The other side ended the call.
  Future<void> _finish() async {
    if (_gone) return;
    _gone = true;
    try {
      await api.post('$_base/leave');
    } on ApiException catch (_) {}
    await _shutdown();
    _set(() => phase = CallPhase.ended);
  }

  Future<void> _teardownPc() async {
    final pc = _pc;
    _pc = null;
    _out = null;
    _in = null;
    _videoSender = null;
    _remoteStream = null;
    if (_renderersReady) remote.srcObject = null;
    hasRemoteVideo = false;
    _lastStats = null;
    await pc?.close();
  }

  Future<void> _shutdown() async {
    _poll?.cancel();
    _stats?.cancel();
    _clock?.cancel();
    _demoStep?.cancel();
    await _teardownPc();
    await _stopStream();
  }

  @override
  void dispose() {
    _disposed = true;
    if (!_gone && !demo && _pc != null) {
      // Closed without pressing leave (back gesture, tab closed): tell the
      // server so the other person isn't left waiting.
      api.post('$_base/leave').catchError((_) => null);
    }
    _gone = true;
    _shutdown().whenComplete(() {
      if (_renderersReady) {
        local.dispose();
        remote.dispose();
      }
    });
    super.dispose();
  }

  // ── demo ────────────────────────────────────────────────────────────────

  /// Starts in the given state for design review, with no server or media.
  void demoAt(CallPhase p, {CallNet n = CallNet.good, Duration? at}) {
    demo = true;
    phase = p;
    net = n;
    peerHere = p == CallPhase.call;
    if (p == CallPhase.call) {
      elapsed = at ?? Duration.zero;
      _startClock();
    }
    if (messages.isEmpty) {
      messages.add(
        const CallMessage(
          'Hello, I can see and hear you clearly. Take your time.',
          fromMe: false,
        ),
      );
    }
  }

  void _demoJoin() {
    _demoStep?.cancel();
    _demoStep = Timer(const Duration(seconds: 3), () {
      _set(() => phase = CallPhase.connecting);
      _demoStep = Timer(const Duration(milliseconds: 1200), () {
        _set(() => demoAt(CallPhase.call));
      });
    });
  }

  /// Design review: long-press the badge to cycle the connection quality.
  void cycleNet() {
    if (!demo) return;
    _set(() => net = CallNet.values[(net.index + 1) % CallNet.values.length]);
  }

  /// "My camera is not working" on the device check.
  void markCameraFailed() => _set(() {
    cameraFailed = true;
    cam = false;
  });
}

class _StatsSample {
  const _StatsSample(this.lost, this.received);
  final int lost;
  final int received;
}

class _Mid {
  const _Mid(this.mid, this.kind);
  final String mid;
  final String kind;
}

/// The mid of each audio/video section in an SDP, in order. Read from the
/// SDP itself because native transceivers don't refresh their mid after
/// setLocalDescription.
List<_Mid> _mids(String sdp) {
  final out = <_Mid>[];
  String? kind;
  for (final raw in const LineSplitter().convert(sdp)) {
    final line = raw.trim();
    if (line.startsWith('m=')) {
      final k = line.substring(2).split(' ').first;
      kind = (k == 'audio' || k == 'video') ? k : null;
    } else if (kind != null && line.startsWith('a=mid:')) {
      out.add(_Mid(line.substring(6), kind));
      kind = null;
    }
  }
  return out;
}
