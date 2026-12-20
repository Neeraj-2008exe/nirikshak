import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../seed/seed.dart';

/// Resolves the signed-in account to its [Officer] row.
///
/// Officers are seeded by email. On an account's first call, the officer row
/// with the matching email is linked to the account's auth user id. An account
/// with no matching officer row gets [NotAnOfficerException].
class OfficerAccess {
  const OfficerAccess._();

  static Future<Officer> current(Session session) async {
    final auth = session.authenticated;
    if (auth == null) {
      // Demo mode: sign-in removed, so unauthenticated calls act as the
      // seeded supervisor (can scan, view dashboard and publish rules).
      return _demo(session);
    }
    final authUserId = auth.userIdentifier;

    final linked = await Officer.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (linked != null) return linked;

    final account = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(UuidValue.fromString(authUserId)),
    );
    final email = account?.email.trim().toLowerCase();
    if (email == null || !Seed.officers.any((o) => o.email == email)) {
      return _demo(session);
    }
    if (email.isEmpty) {
      throw NotAnOfficerException(
        message: 'This account is not registered as an officer.',
      );
    }

    return _linkOrDemo(session, email, authUserId);
  }

  static Future<Officer> _linkOrDemo(
    Session session,
    String email,
    String authUserId,
  ) async {
    return session.db.transaction((tx) async {
      final unlinked = await Officer.db.findFirstRow(
        session,
        where: (t) => t.email.equals(email) & t.authUserId.equals(null),
        transaction: tx,
      );
      if (unlinked == null) {
        throw NotAnOfficerException(
          message: 'This account is not registered as an officer.',
        );
      }
      return Officer.db.updateRow(
        session,
        unlinked.copyWith(authUserId: authUserId),
        transaction: tx,
      );
    });
  }

  static Future<Officer> _demo(Session session) async {
    final demo = await Officer.db.findFirstRow(
      session,
      where: (t) => t.email.equals('meena@nirikshak.demo'),
    );
    if (demo == null) {
      throw NotAnOfficerException(message: 'Demo officer not seeded.');
    }
    return demo;
  }

  /// Like [current], but also requires the supervisor role.
  static Future<Officer> supervisor(Session session) async {
    final officer = await current(session);
    if (officer.role != OfficerRole.supervisor) {
      throw NotAnOfficerException(message: 'Supervisor role required.');
    }
    return officer;
  }
}
