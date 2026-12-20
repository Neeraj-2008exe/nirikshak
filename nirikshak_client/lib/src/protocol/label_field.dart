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
import 'field_status.dart' as _iivhpjqb;

/// One field read from the label by the vision model, possibly edited by the officer.
abstract class LabelField
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LabelField._({
    required this.key,
    required this.status,
    required this.value,
    required this.confidence,
    required this.evidence,
    required this.source,
    required this.officerVerified,
    this.photoIndex,
  });

  factory LabelField({
    required String key,
    required _iivhpjqb.FieldStatus status,
    required String value,
    required double confidence,
    required String evidence,
    required String source,
    required bool officerVerified,
    int? photoIndex,
  }) = _LabelFieldImpl;

  factory LabelField.fromJson(Map<String, dynamic> jsonSerialization) {
    return LabelField(
      key: jsonSerialization['key'] as String,
      status: _iivhpjqb.FieldStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      value: jsonSerialization['value'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      evidence: jsonSerialization['evidence'] as String,
      source: jsonSerialization['source'] as String,
      officerVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['officerVerified'],
      ),
      photoIndex: jsonSerialization['photoIndex'] as int?,
    );
  }

  String key;

  _iivhpjqb.FieldStatus status;

  String value;

  double confidence;

  String evidence;

  String source;

  bool officerVerified;

  /// 0-based index of the photo that best showed this field.
  int? photoIndex;

  /// Returns a shallow copy of this [LabelField]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LabelField copyWith({
    String? key,
    _iivhpjqb.FieldStatus? status,
    String? value,
    double? confidence,
    String? evidence,
    String? source,
    bool? officerVerified,
    int? photoIndex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LabelField',
      'key': key,
      'status': status.toJson(),
      'value': value,
      'confidence': confidence,
      'evidence': evidence,
      'source': source,
      'officerVerified': officerVerified,
      if (photoIndex != null) 'photoIndex': photoIndex,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LabelField',
      'key': key,
      'status': status.toJson(),
      'value': value,
      'confidence': confidence,
      'evidence': evidence,
      'source': source,
      'officerVerified': officerVerified,
      if (photoIndex != null) 'photoIndex': photoIndex,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LabelFieldImpl extends LabelField {
  _LabelFieldImpl({
    required String key,
    required _iivhpjqb.FieldStatus status,
    required String value,
    required double confidence,
    required String evidence,
    required String source,
    required bool officerVerified,
    int? photoIndex,
  }) : super._(
         key: key,
         status: status,
         value: value,
         confidence: confidence,
         evidence: evidence,
         source: source,
         officerVerified: officerVerified,
         photoIndex: photoIndex,
       );

  /// Returns a shallow copy of this [LabelField]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LabelField copyWith({
    String? key,
    _iivhpjqb.FieldStatus? status,
    String? value,
    double? confidence,
    String? evidence,
    String? source,
    bool? officerVerified,
    Object? photoIndex = _Undefined,
  }) {
    return LabelField(
      key: key ?? this.key,
      status: status ?? this.status,
      value: value ?? this.value,
      confidence: confidence ?? this.confidence,
      evidence: evidence ?? this.evidence,
      source: source ?? this.source,
      officerVerified: officerVerified ?? this.officerVerified,
      photoIndex: photoIndex is int? ? photoIndex : this.photoIndex,
    );
  }
}
