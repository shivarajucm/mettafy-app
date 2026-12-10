import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/core/session/app_session.dart';
import 'package:mettafy/core/session/return_to.dart';

void main() {
  tearDown(ReturnTo.clear);

  test('a member continues to the remembered page, once', () {
    ReturnTo.remember('/care');
    expect(ReturnTo.take(AppRole.consumer), '/care');
    expect(ReturnTo.take(AppRole.consumer), isNull);
  });

  test('each role only continues inside its own area', () {
    ReturnTo.remember('/pro/clients');
    expect(ReturnTo.take(AppRole.consumer), isNull);
    ReturnTo.remember('/care?x=1');
    expect(ReturnTo.take(AppRole.professional), isNull);
    ReturnTo.remember('/pro/clients');
    expect(ReturnTo.take(AppRole.professional), '/pro/clients');
    ReturnTo.remember('/admin/users');
    expect(ReturnTo.take(AppRole.admin), '/admin/users');
  });
}
