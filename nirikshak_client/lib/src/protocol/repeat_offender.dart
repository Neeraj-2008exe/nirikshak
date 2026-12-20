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

abstract class RepeatOffender
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RepeatOffender._({
    required this.gtin,
    required this.brand,
    required this.flaggedCount,
    required this.officerCount,
  });

  factory RepeatOffender({
    required String gtin,
    required String brand,
    required int flaggedCount,
    required int officerCount,
  }) = _RepeatOffenderImpl;

  factory RepeatOffender.fromJson(Map<String, dynamic> jsonSerialization) {
    return RepeatOffender(
      gtin: jsonSerialization['gtin'] as String,
      brand: jsonSerialization['brand'] as String,
      flaggedCount: jsonSerialization['flaggedCount'] as int,
      officerCount: jsonSerialization['officerCount'] as int,
    );
  }

  String gtin;

  String brand;

  int flaggedCount;

  int officerCount;

  /// Returns a shallow copy of this [RepeatOffender]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RepeatOffender copyWith({
    String? gtin,
    String? brand,
    int? flaggedCount,
    int? officerCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RepeatOffender',
      'gtin': gtin,
      'brand': brand,
      'flaggedCount': flaggedCount,
      'officerCount': officerCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RepeatOffender',
      'gtin': gtin,
      'brand': brand,
      'flaggedCount': flaggedCount,
      'officerCount': officerCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RepeatOffenderImpl extends RepeatOffender {
  _RepeatOffenderImpl({
    required String gtin,
    required String brand,
    required int flaggedCount,
    required int officerCount,
  }) : super._(
         gtin: gtin,
         brand: brand,
         flaggedCount: flaggedCount,
         officerCount: officerCount,
       );

  /// Returns a shallow copy of this [RepeatOffender]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RepeatOffender copyWith({
    String? gtin,
    String? brand,
    int? flaggedCount,
    int? officerCount,
  }) {
    return RepeatOffender(
      gtin: gtin ?? this.gtin,
      brand: brand ?? this.brand,
      flaggedCount: flaggedCount ?? this.flaggedCount,
      officerCount: officerCount ?? this.officerCount,
    );
  }
}
