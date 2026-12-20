import 'dart:convert';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';
import 'package:nirikshak_server/src/generated/protocol.dart';
import 'package:nirikshak_server/src/seed/seed.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'inspection_flow_test.dart' show FakeExtractor, createAccount;
import 'test_tools/serverpod_test_tools.dart';

void main() {
  LabelExtractor.override = FakeExtractor();

  withServerpod('Given rules publishing', (sessionBuilder, endpoints) {
    late Session session;
    late TestSessionBuilder asha;
    late TestSessionBuilder meena;

    setUp(() async {
      session = sessionBuilder.build();
      await Seed.ifEmpty(session);
      TestSessionBuilder as(String uuid) => sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(uuid, {}),
      );
      asha = as(await createAccount(session, 'asha@nirikshak.demo'));
      meena = as(await createAccount(session, 'meena@nirikshak.demo'));
    });

    test('an inspector cannot publish', () async {
      expect(
        () => endpoints.rules.publish(asha, 'v2', {}, {}),
        throwsA(isA<NotAnOfficerException>()),
      );
    });

    test('a supervisor publishes v2 and only v2 is active', () async {
      final v2 = await endpoints.rules.publish(
        meena,
        'Rules v2',
        {
          'R11': jsonEncode({'failOnAbsent': true}),
        },
        {},
      );
      expect(v2.version, 2);
      final active = await endpoints.rules.active(asha);
      expect(active.version, 2);
      final r11 = active.rules!.firstWhere((r) => r.code == 'R11');
      expect(jsonDecode(r11.paramsJson), {'failOnAbsent': true});
      final history = await endpoints.rules.history(asha);
      expect(history.map((s) => (s.version, s.active)), [
        (2, true),
        (1, false),
      ]);
    });

    test('unknown rule codes are refused and nothing changes', () async {
      await expectLater(
        () => endpoints.rules.publish(meena, 'bad', {'R99': '{}'}, {}),
        throwsA(isA<ArgumentError>()),
      );
      expect((await endpoints.rules.active(asha)).version, 1);
    });
  });
}
