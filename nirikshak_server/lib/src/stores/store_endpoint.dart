import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../officers/officer_access.dart';

/// Shops that officers inspect.
class StoreEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// Stores in the signed-in officer's district, sorted by name.
  Future<List<Store>> list(Session session) async {
    final officer = await OfficerAccess.current(session);
    return Store.db.find(
      session,
      where: (t) => t.district.equals(officer.district),
      orderBy: (t) => t.name,
    );
  }
}
