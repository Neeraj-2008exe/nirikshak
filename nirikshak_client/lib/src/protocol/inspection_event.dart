/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:nirikshak_client/src/protocol/protocol.dart' as _i951cdua;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'outcome.dart' as _i76t1xe4;

/// Streamed to every dashboard and phone on channel insp:all.
abstract class InspectionEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InspectionEvent._({
    required this.inspectionId,
    required this.storeId,
    required this.storeName,
    required this.officerName,
    required this.outcome,
    required this.flaggedRuleCodes,
    this.imageUrl,
    required this.storeRiskScore,
    required this.ruleSetVersion,
    required this.createdAt,
  });

  factory InspectionEvent({
    required int inspectionId,
    required int storeId,
    required String storeName,
    required String officerName,
    required _i76t1xe4.Outcome outcome,
    required List<String> flaggedRuleCodes,
    String? imageUrl,
    required double storeRiskScore,
    required int ruleSetVersion,
    required DateTime createdAt,
  }) = _InspectionEventImpl;

  factory InspectionEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectionEvent(
      inspectionId: jsonSerialization['inspectionId'] as int,
      storeId: jsonSerialization['storeId'] as int,
      storeName: jsonSerialization['storeName'] as String,
      officerName: jsonSerialization['officerName'] as String,
      outcome: _i76t1xe4.Outcome.fromJson(
        (jsonSerialization['outcome'] as String),
      ),
      flaggedRuleCodes: _i951cdua.Protocol().deserialize<List<String>>(
        jsonSerialization['flaggedRuleCodes'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      storeRiskScore: (jsonSerialization['storeRiskScore'] as num).toDouble(),
      ruleSetVersion: jsonSerialization['ruleSetVersion'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int inspectionId;

  int storeId;

  String storeName;

  String officerName;

  _i76t1xe4.Outcome outcome;

  List<String> flaggedRuleCodes;

  String? imageUrl;

  double storeRiskScore;

  int ruleSetVersion;

  DateTime createdAt;

  /// Returns a shallow copy of this [InspectionEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InspectionEvent copyWith({
    int? inspectionId,
    int? storeId,
    String? storeName,
    String? officerName,
    _i76t1xe4.Outcome? outcome,
    List<String>? flaggedRuleCodes,
    String? imageUrl,
    double? storeRiskScore,
    int? ruleSetVersion,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectionEvent',
      'inspectionId': inspectionId,
      'storeId': storeId,
      'storeName': storeName,
      'officerName': officerName,
      'outcome': outcome.toJson(),
      'flaggedRuleCodes': flaggedRuleCodes.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'storeRiskScore': storeRiskScore,
      'ruleSetVersion': ruleSetVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectionEvent',
      'inspectionId': inspectionId,
      'storeId': storeId,
      'storeName': storeName,
      'officerName': officerName,
      'outcome': outcome.toJson(),
      'flaggedRuleCodes': flaggedRuleCodes.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'storeRiskScore': storeRiskScore,
      'ruleSetVersion': ruleSetVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InspectionEventImpl extends InspectionEvent {
  _InspectionEventImpl({
    required int inspectionId,
    required int storeId,
    required String storeName,
    required String officerName,
    required _i76t1xe4.Outcome outcome,
    required List<String> flaggedRuleCodes,
    String? imageUrl,
    required double storeRiskScore,
    required int ruleSetVersion,
    required DateTime createdAt,
  }) : super._(
         inspectionId: inspectionId,
         storeId: storeId,
         storeName: storeName,
         officerName: officerName,
         outcome: outcome,
         flaggedRuleCodes: flaggedRuleCodes,
         imageUrl: imageUrl,
         storeRiskScore: storeRiskScore,
         ruleSetVersion: ruleSetVersion,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InspectionEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InspectionEvent copyWith({
    int? inspectionId,
    int? storeId,
    String? storeName,
    String? officerName,
    _i76t1xe4.Outcome? outcome,
    List<String>? flaggedRuleCodes,
    Object? imageUrl = _Undefined,
    double? storeRiskScore,
    int? ruleSetVersion,
    DateTime? createdAt,
  }) {
    return InspectionEvent(
      inspectionId: inspectionId ?? this.inspectionId,
      storeId: storeId ?? this.storeId,
      storeName: storeName ?? this.storeName,
      officerName: officerName ?? this.officerName,
      outcome: outcome ?? this.outcome,
      flaggedRuleCodes:
          flaggedRuleCodes ?? this.flaggedRuleCodes.map((e0) => e0).toList(),
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      storeRiskScore: storeRiskScore ?? this.storeRiskScore,
      ruleSetVersion: ruleSetVersion ?? this.ruleSetVersion,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
