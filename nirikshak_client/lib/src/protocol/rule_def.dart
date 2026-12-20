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

/// One rule inside a rule set. Thresholds and keyword lists live in paramsJson.
abstract class RuleDef
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RuleDef._({
    this.id,
    required this.ruleSetId,
    required this.code,
    required this.title,
    required this.legalRef,
    required this.paramsJson,
    required this.enabled,
  });

  factory RuleDef({
    int? id,
    required int ruleSetId,
    required String code,
    required String title,
    required String legalRef,
    required String paramsJson,
    required bool enabled,
  }) = _RuleDefImpl;

  factory RuleDef.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleDef(
      id: jsonSerialization['id'] as int?,
      ruleSetId: jsonSerialization['ruleSetId'] as int,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      legalRef: jsonSerialization['legalRef'] as String,
      paramsJson: jsonSerialization['paramsJson'] as String,
      enabled: _isc.BoolJsonExtension.fromJson(jsonSerialization['enabled']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ruleSetId;

  String code;

  String title;

  String legalRef;

  String paramsJson;

  bool enabled;

  /// Returns a shallow copy of this [RuleDef]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RuleDef copyWith({
    int? id,
    int? ruleSetId,
    String? code,
    String? title,
    String? legalRef,
    String? paramsJson,
    bool? enabled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleDef',
      if (id != null) 'id': id,
      'ruleSetId': ruleSetId,
      'code': code,
      'title': title,
      'legalRef': legalRef,
      'paramsJson': paramsJson,
      'enabled': enabled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleDef',
      if (id != null) 'id': id,
      'ruleSetId': ruleSetId,
      'code': code,
      'title': title,
      'legalRef': legalRef,
      'paramsJson': paramsJson,
      'enabled': enabled,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleDefImpl extends RuleDef {
  _RuleDefImpl({
    int? id,
    required int ruleSetId,
    required String code,
    required String title,
    required String legalRef,
    required String paramsJson,
    required bool enabled,
  }) : super._(
         id: id,
         ruleSetId: ruleSetId,
         code: code,
         title: title,
         legalRef: legalRef,
         paramsJson: paramsJson,
         enabled: enabled,
       );

  /// Returns a shallow copy of this [RuleDef]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RuleDef copyWith({
    Object? id = _Undefined,
    int? ruleSetId,
    String? code,
    String? title,
    String? legalRef,
    String? paramsJson,
    bool? enabled,
  }) {
    return RuleDef(
      id: id is int? ? id : this.id,
      ruleSetId: ruleSetId ?? this.ruleSetId,
      code: code ?? this.code,
      title: title ?? this.title,
      legalRef: legalRef ?? this.legalRef,
      paramsJson: paramsJson ?? this.paramsJson,
      enabled: enabled ?? this.enabled,
    );
  }
}
