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

/// A price sticker seen on the pack.
abstract class StickerObs
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StickerObs._({
    required this.coversField,
    required this.stickerText,
    required this.stickerMrp,
    required this.underlyingMrp,
    required this.originalVisible,
  });

  factory StickerObs({
    required String coversField,
    required String stickerText,
    required String stickerMrp,
    required String underlyingMrp,
    required bool originalVisible,
  }) = _StickerObsImpl;

  factory StickerObs.fromJson(Map<String, dynamic> jsonSerialization) {
    return StickerObs(
      coversField: jsonSerialization['coversField'] as String,
      stickerText: jsonSerialization['stickerText'] as String,
      stickerMrp: jsonSerialization['stickerMrp'] as String,
      underlyingMrp: jsonSerialization['underlyingMrp'] as String,
      originalVisible: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['originalVisible'],
      ),
    );
  }

  String coversField;

  String stickerText;

  String stickerMrp;

  String underlyingMrp;

  bool originalVisible;

  /// Returns a shallow copy of this [StickerObs]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StickerObs copyWith({
    String? coversField,
    String? stickerText,
    String? stickerMrp,
    String? underlyingMrp,
    bool? originalVisible,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StickerObs',
      'coversField': coversField,
      'stickerText': stickerText,
      'stickerMrp': stickerMrp,
      'underlyingMrp': underlyingMrp,
      'originalVisible': originalVisible,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StickerObs',
      'coversField': coversField,
      'stickerText': stickerText,
      'stickerMrp': stickerMrp,
      'underlyingMrp': underlyingMrp,
      'originalVisible': originalVisible,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StickerObsImpl extends StickerObs {
  _StickerObsImpl({
    required String coversField,
    required String stickerText,
    required String stickerMrp,
    required String underlyingMrp,
    required bool originalVisible,
  }) : super._(
         coversField: coversField,
         stickerText: stickerText,
         stickerMrp: stickerMrp,
         underlyingMrp: underlyingMrp,
         originalVisible: originalVisible,
       );

  /// Returns a shallow copy of this [StickerObs]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StickerObs copyWith({
    String? coversField,
    String? stickerText,
    String? stickerMrp,
    String? underlyingMrp,
    bool? originalVisible,
  }) {
    return StickerObs(
      coversField: coversField ?? this.coversField,
      stickerText: stickerText ?? this.stickerText,
      stickerMrp: stickerMrp ?? this.stickerMrp,
      underlyingMrp: underlyingMrp ?? this.underlyingMrp,
      originalVisible: originalVisible ?? this.originalVisible,
    );
  }
}
