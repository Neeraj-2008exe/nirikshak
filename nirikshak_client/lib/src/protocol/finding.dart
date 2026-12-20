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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'coverage_status.dart' as _ie3wog8x;
import 'outcome.dart' as _i76t1xe4;

/// The result of one rule on one inspection.
abstract class Finding
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Finding._({
    this.id,
    required this.inspectionId,
    required this.ruleCode,
    required this.title,
    required this.legalRef,
    required this.outcome,
    required this.message,
    this.evidenceText,
    this.retakeHint,
    bool? advisory,
    this.coverage,
  }) : advisory = advisory ?? false;

  factory Finding({
    int? id,
    required int inspectionId,
    required String ruleCode,
    required String title,
    required String legalRef,
    required _i76t1xe4.Outcome outcome,
    required String message,
    String? evidenceText,
    String? retakeHint,
    bool? advisory,
    _ie3wog8x.CoverageStatus? coverage,
  }) = _FindingImpl;

  factory Finding.fromJson(Map<String, dynamic> jsonSerialization) {
    return Finding(
      id: jsonSerialization['id'] as int?,
      inspectionId: jsonSerialization['inspectionId'] as int,
      ruleCode: jsonSerialization['ruleCode'] as String,
      title: jsonSerialization['title'] as String,
      legalRef: jsonSerialization['legalRef'] as String,
      outcome: _i76t1xe4.Outcome.fromJson(
        (jsonSerialization['outcome'] as String),
      ),
      message: jsonSerialization['message'] as String,
      evidenceText: jsonSerialization['evidenceText'] as String?,
      retakeHint: jsonSerialization['retakeHint'] as String?,
      advisory: jsonSerialization['advisory'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['advisory']),
      coverage: jsonSerialization['coverage'] == null
          ? null
          : _ie3wog8x.CoverageStatus.fromJson(
              (jsonSerialization['coverage'] as String),
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int inspectionId;

  String ruleCode;

  String title;

  String legalRef;

  _i76t1xe4.Outcome outcome;

  String message;

  String? evidenceText;

  String? retakeHint;

  bool advisory;

  _ie3wog8x.CoverageStatus? coverage;

  /// Returns a shallow copy of this [Finding]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Finding copyWith({
    int? id,
    int? inspectionId,
    String? ruleCode,
    String? title,
    String? legalRef,
    _i76t1xe4.Outcome? outcome,
    String? message,
    String? evidenceText,
    String? retakeHint,
    bool? advisory,
    _ie3wog8x.CoverageStatus? coverage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Finding',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'ruleCode': ruleCode,
      'title': title,
      'legalRef': legalRef,
      'outcome': outcome.toJson(),
      'message': message,
      if (evidenceText != null) 'evidenceText': evidenceText,
      if (retakeHint != null) 'retakeHint': retakeHint,
      'advisory': advisory,
      if (coverage != null) 'coverage': coverage?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Finding',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'ruleCode': ruleCode,
      'title': title,
      'legalRef': legalRef,
      'outcome': outcome.toJson(),
      'message': message,
      if (evidenceText != null) 'evidenceText': evidenceText,
      if (retakeHint != null) 'retakeHint': retakeHint,
      'advisory': advisory,
      if (coverage != null) 'coverage': coverage?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FindingImpl extends Finding {
  _FindingImpl({
    int? id,
    required int inspectionId,
    required String ruleCode,
    required String title,
    required String legalRef,
    required _i76t1xe4.Outcome outcome,
    required String message,
    String? evidenceText,
    String? retakeHint,
    bool? advisory,
    _ie3wog8x.CoverageStatus? coverage,
  }) : super._(
         id: id,
         inspectionId: inspectionId,
         ruleCode: ruleCode,
         title: title,
         legalRef: legalRef,
         outcome: outcome,
         message: message,
         evidenceText: evidenceText,
         retakeHint: retakeHint,
         advisory: advisory,
         coverage: coverage,
       );

  /// Returns a shallow copy of this [Finding]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Finding copyWith({
    Object? id = _Undefined,
    int? inspectionId,
    String? ruleCode,
    String? title,
    String? legalRef,
    _i76t1xe4.Outcome? outcome,
    String? message,
    Object? evidenceText = _Undefined,
    Object? retakeHint = _Undefined,
    bool? advisory,
    Object? coverage = _Undefined,
  }) {
    return Finding(
      id: id is int? ? id : this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      ruleCode: ruleCode ?? this.ruleCode,
      title: title ?? this.title,
      legalRef: legalRef ?? this.legalRef,
      outcome: outcome ?? this.outcome,
      message: message ?? this.message,
      evidenceText: evidenceText is String? ? evidenceText : this.evidenceText,
      retakeHint: retakeHint is String? ? retakeHint : this.retakeHint,
      advisory: advisory ?? this.advisory,
      coverage: coverage is _ie3wog8x.CoverageStatus?
          ? coverage
          : this.coverage,
    );
  }
}
