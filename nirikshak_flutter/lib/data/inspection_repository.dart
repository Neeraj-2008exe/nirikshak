import 'dart:typed_data';

import 'package:nirikshak_client/nirikshak_client.dart';

/// Repository abstraction over all Nirikshak server endpoints.
///
/// Allows every screen to run against deterministic fake data until all
/// backend endpoints are connected in `nirikshak_client`.
abstract class InspectionRepository {
  /// Returns the currently authenticated officer profile (`officer.me`).
  Future<Officer> me();

  /// Lists stores in the officer's district sorted by name (`store.list`).
  Future<List<Store>> list();

  /// Requests a signed upload ticket for a new inspection (`inspection.requestUpload`).
  Future<UploadTicket> requestUpload(int storeId);

  /// Uploads raw compressed photo bytes using the server [ticket].
  Future<void> uploadPhoto(UploadTicket ticket, Uint8List bytes);

  /// Runs AI label reading for the uploaded photo (`inspection.finalizeUpload`).
  Future<Inspection> finalizeUpload(int inspectionId);

  /// Uploads 1..6 photos of the same pack in one request and returns a merged
  /// extraction (`inspection.extractPhotos`). When [inspectionId] is set
  /// ("Capture more"), photos are appended to that inspection and re-read.
  Future<Inspection> extractPhotos(
    int storeId,
    List<Uint8List> images,
    List<PhotoSurface> surfaces,
    List<PhotoKind> kinds, {
    int? inspectionId,
    InspectionContext? context,
  });

  /// Saves officer-verified fields and evaluates rules (`inspection.confirmAndEvaluate`).
  Future<InspectionResult> confirmAndEvaluate(
    int inspectionId,
    List<LabelField> confirmed,
    double? measuredNetQty, {
    InspectionContext? context,
  });

  /// Fetches a single evaluated inspection result (`inspection.get`).
  Future<InspectionResult> get(int inspectionId);

  /// Returns recent inspection events with optional filters (`inspection.gallery`).
  Future<List<InspectionEvent>> gallery(
    int? storeId,
    Outcome? outcome,
    int limit,
    int offset,
  );

  /// Streams live inspection events (`dashboard.liveFeed`).
  Stream<InspectionEvent> liveFeed();

  /// District stores, riskiest first (`dashboard.leaderboard`).
  Future<List<Store>> leaderboard(int limit);

  /// Barcodes flagged by two or more officers (`dashboard.repeatOffenders`).
  Future<List<RepeatOffender>> repeatOffenders();

  /// The active rule set with its rules (`rules.active`).
  Future<RuleSet> activeRules();

  /// Published versions, newest first (`rules.history`).
  Future<List<RuleSet>> ruleHistory();

  /// Publishes the next version; supervisors only (`rules.publish`).
  Future<RuleSet> publishRules(
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  );
}
