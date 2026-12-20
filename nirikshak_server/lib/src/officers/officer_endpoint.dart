import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'officer_access.dart';

/// The signed-in officer's own profile.
class OfficerEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// Returns the officer linked to the signed-in account.
  Future<Officer> me(Session session) => OfficerAccess.current(session);
}
