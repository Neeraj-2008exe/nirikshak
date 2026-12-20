import 'package:nirikshak_server/src/generated/protocol.dart';
import 'package:nirikshak_server/src/seed/seed.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Creates an auth user with an email account and returns its user id.
Future<String> createAccount(Session session, String email) async {
  final user = await AuthUser.db.insertRow(session, AuthUser(scopeNames: {}));
  await EmailAccount.db.insertRow(
    session,
    EmailAccount(authUserId: user.id!, email: email, passwordHash: 'x'),
  );
  return user.id!.uuid;
}

void main() {
  withServerpod('Given the seeded demo district', (sessionBuilder, endpoints) {
    late Session session;

    setUp(() async {
      session = sessionBuilder.build();
      await Seed.ifEmpty(session);
    });

    TestSessionBuilder signedInAs(String userId) => sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userId, {}),
    );

    test('seeding is idempotent and creates Rules v1 with 14 rules', () async {
      await Seed.ifEmpty(session);
      expect(await Officer.db.count(session), 3);
      expect(await Store.db.count(session), 6);
      expect(await Product.db.count(session), 6);
      final sets = await RuleSet.db.find(
        session,
        include: RuleSet.include(rules: RuleDef.includeList()),
      );
      expect(sets, hasLength(1));
      expect(sets.single.active, isTrue);
      expect(sets.single.rules, hasLength(14));
    });

    test(
      'me links a seeded officer by email on first call, then by id',
      () async {
        final userId = await createAccount(session, 'Asha@Nirikshak.demo');
        final first = await endpoints.officer.me(signedInAs(userId));
        expect(first.name, 'Asha Patil');
        expect(first.authUserId, userId);

        final second = await endpoints.officer.me(signedInAs(userId));
        expect(second.id, first.id);
      },
    );

    test('store list returns the officer district sorted by name', () async {
      final userId = await createAccount(session, 'meena@nirikshak.demo');
      final stores = await endpoints.store.list(signedInAs(userId));
      expect(stores, hasLength(6));
      expect(
        stores.map((s) => s.name).toList(),
        [...stores.map((s) => s.name)]..sort(),
      );
      expect(stores.every((s) => s.district == Seed.district), isTrue);
    });
  });
}
