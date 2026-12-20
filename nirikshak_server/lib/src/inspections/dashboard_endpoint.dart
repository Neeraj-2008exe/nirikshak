import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../officers/officer_access.dart';
import 'inspection_endpoint.dart';

/// Live feed shared by every phone and the web dashboard.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  Stream<InspectionEvent> liveFeed(Session session) async* {
    final officer = await OfficerAccess.current(session);
    await for (final e in session.messages.createStream<InspectionEvent>(
      InspectionEndpoint.liveChannel,
    )) {
      // Only events from stores in the officer's district.
      final store = await Store.db.findById(session, e.storeId);
      if (store?.district == officer.district) yield e;
    }
  }

  /// Stores in the officer's district, riskiest first (ties by id).
  /// [limit] is clamped to 1..50.
  Future<List<Store>> leaderboard(Session session, int limit) async {
    final officer = await OfficerAccess.current(session);
    return Store.db.find(
      session,
      where: (t) => t.district.equals(officer.district),
      orderByList: (t) => [t.riskScore.desc(), t.id.asc()],
      limit: limit.clamp(1, 50),
    );
  }

  /// Barcodes flagged as potential non-compliance at least twice, by at
  /// least two different officers, in the officer's district.
  /// One officer repeating a scan is not enough to call it a pattern.
  Future<List<RepeatOffender>> repeatOffenders(Session session) async {
    final officer = await OfficerAccess.current(session);
    final storeIds = {
      for (final s in await Store.db.find(
        session,
        where: (t) => t.district.equals(officer.district),
      ))
        s.id!,
    };
    if (storeIds.isEmpty) return const [];

    final flagged = await Inspection.db.find(
      session,
      where: (t) =>
          t.storeId.inSet(storeIds) &
          t.status.equals(InspectionStatus.evaluated) &
          t.outcome.equals(Outcome.potentialNonCompliance) &
          t.gtin.notEquals(null),
    );

    final counts = <String, int>{};
    final officers = <String, Set<int>>{};
    final labelBrand = <String, String>{};
    for (final i in flagged) {
      final gtin = i.gtin!;
      counts[gtin] = (counts[gtin] ?? 0) + 1;
      officers.putIfAbsent(gtin, () => {}).add(i.officerId);
      final brand = i.labelFields
          ?.where((f) => f.key == 'brand' && f.value.trim().isNotEmpty)
          .map((f) => f.value.trim())
          .firstOrNull;
      if (brand != null) labelBrand.putIfAbsent(gtin, () => brand);
    }

    final repeat = [
      for (final g in counts.keys)
        if (counts[g]! >= 2 && officers[g]!.length >= 2) g,
    ];
    if (repeat.isEmpty) return const [];

    final products = {
      for (final p in await Product.db.find(
        session,
        where: (t) => t.gtin.inSet(repeat.toSet()),
      ))
        p.gtin: p.brand,
    };

    return [
      for (final g in repeat)
        RepeatOffender(
          gtin: g,
          brand: products[g] ?? labelBrand[g] ?? 'Unknown brand',
          flaggedCount: counts[g]!,
          officerCount: officers[g]!.length,
        ),
    ]..sort((a, b) {
      final c = b.flaggedCount.compareTo(a.flaggedCount);
      return c != 0 ? c : a.gtin.compareTo(b.gtin);
    });
  }
}
