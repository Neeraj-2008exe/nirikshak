import 'dart:typed_data';

import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/app_exceptions.dart';
import '../client.dart';
import 'inspection_repository.dart';

/// Live [InspectionRepository] backed by the generated Serverpod [Client].
class ServerpodInspectionRepository implements InspectionRepository {
  ServerpodInspectionRepository({Client? serverpodClient})
    : _client = serverpodClient;

  final Client? _client;

  Client get _resolvedClient => _client ?? client;

  @override
  Future<Officer> me() {
    return _resolvedClient.officer.me();
  }

  @override
  Future<List<Store>> list() {
    return _resolvedClient.store.list();
  }

  @override
  Future<UploadTicket> requestUpload(int storeId) {
    return _resolvedClient.inspection.requestUpload(storeId);
  }

  @override
  Future<void> uploadPhoto(UploadTicket ticket, Uint8List bytes) async {
    final uploader = FileUploader(ticket.uploadDescription);
    final uploaded = await uploader.uploadByteData(ByteData.sublistView(bytes));
    if (!uploaded) {
      throw const PhotoUploadException();
    }
  }

  @override
  Future<Inspection> finalizeUpload(int inspectionId) {
    return _resolvedClient.inspection.finalizeUpload(inspectionId);
  }

  @override
  Future<Inspection> extractPhotos(
    int storeId,
    List<Uint8List> images,
    List<PhotoSurface> surfaces,
    List<PhotoKind> kinds, {
    int? inspectionId,
    InspectionContext? context,
  }) {
    // Enum lists are sent as plain name strings via the raw call: the generated
    // client encodes them through a dynamic toJson() that the release web
    // build can strip, which made the server reject `surfaces`.
    return _resolvedClient.inspection.caller.callServerEndpoint<Inspection>(
      'inspection',
      'extractPhotos',
      {
        'storeId': storeId,
        'images': [for (final bytes in images) ByteData.sublistView(bytes)],
        'surfaces': [for (final s in surfaces) s.toJson()],
        'kinds': [for (final k in kinds) k.toJson()],
        'inspectionId': inspectionId,
        'context': context,
      },
    );
  }

  @override
  Future<InspectionResult> confirmAndEvaluate(
    int inspectionId,
    List<LabelField> confirmed,
    double? measuredNetQty, {
    InspectionContext? context,
  }) {
    return _resolvedClient.inspection.confirmAndEvaluate(
      inspectionId,
      confirmed,
      measuredNetQty,
      context: context,
    );
  }

  @override
  Future<InspectionResult> get(int inspectionId) {
    return _resolvedClient.inspection.get(inspectionId);
  }

  @override
  Future<List<InspectionEvent>> gallery(
    int? storeId,
    Outcome? outcome,
    int limit,
    int offset,
  ) {
    return _resolvedClient.inspection.gallery(storeId, outcome, limit, offset);
  }

  @override
  Stream<InspectionEvent> liveFeed() {
    return _resolvedClient.dashboard.liveFeed();
  }

  @override
  Future<List<Store>> leaderboard(int limit) {
    return _resolvedClient.dashboard.leaderboard(limit);
  }

  @override
  Future<List<RepeatOffender>> repeatOffenders() {
    return _resolvedClient.dashboard.repeatOffenders();
  }

  @override
  Future<RuleSet> activeRules() => _resolvedClient.rules.active();

  @override
  Future<List<RuleSet>> ruleHistory() => _resolvedClient.rules.history();

  @override
  Future<RuleSet> publishRules(
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  ) => _resolvedClient.rules.publish(title, paramsByCode, enabledByCode);
}
