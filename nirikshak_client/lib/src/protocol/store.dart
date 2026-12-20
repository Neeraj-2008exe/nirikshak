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

/// A shop that officers inspect. Coordinates are seeded; no GPS permission.
abstract class Store
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Store._({
    this.id,
    required this.name,
    required this.district,
    required this.address,
    required this.lat,
    required this.lng,
    double? riskScore,
    int? inspectionCount,
    int? flaggedCount,
    this.lastInspectedAt,
  }) : riskScore = riskScore ?? 0.0,
       inspectionCount = inspectionCount ?? 0,
       flaggedCount = flaggedCount ?? 0;

  factory Store({
    int? id,
    required String name,
    required String district,
    required String address,
    required double lat,
    required double lng,
    double? riskScore,
    int? inspectionCount,
    int? flaggedCount,
    DateTime? lastInspectedAt,
  }) = _StoreImpl;

  factory Store.fromJson(Map<String, dynamic> jsonSerialization) {
    return Store(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      district: jsonSerialization['district'] as String,
      address: jsonSerialization['address'] as String,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      riskScore: (jsonSerialization['riskScore'] as num?)?.toDouble(),
      inspectionCount: jsonSerialization['inspectionCount'] as int?,
      flaggedCount: jsonSerialization['flaggedCount'] as int?,
      lastInspectedAt: jsonSerialization['lastInspectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastInspectedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String district;

  String address;

  double lat;

  double lng;

  double riskScore;

  int inspectionCount;

  int flaggedCount;

  DateTime? lastInspectedAt;

  /// Returns a shallow copy of this [Store]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Store copyWith({
    int? id,
    String? name,
    String? district,
    String? address,
    double? lat,
    double? lng,
    double? riskScore,
    int? inspectionCount,
    int? flaggedCount,
    DateTime? lastInspectedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Store',
      if (id != null) 'id': id,
      'name': name,
      'district': district,
      'address': address,
      'lat': lat,
      'lng': lng,
      'riskScore': riskScore,
      'inspectionCount': inspectionCount,
      'flaggedCount': flaggedCount,
      if (lastInspectedAt != null) 'lastInspectedAt': lastInspectedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Store',
      if (id != null) 'id': id,
      'name': name,
      'district': district,
      'address': address,
      'lat': lat,
      'lng': lng,
      'riskScore': riskScore,
      'inspectionCount': inspectionCount,
      'flaggedCount': flaggedCount,
      if (lastInspectedAt != null) 'lastInspectedAt': lastInspectedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoreImpl extends Store {
  _StoreImpl({
    int? id,
    required String name,
    required String district,
    required String address,
    required double lat,
    required double lng,
    double? riskScore,
    int? inspectionCount,
    int? flaggedCount,
    DateTime? lastInspectedAt,
  }) : super._(
         id: id,
         name: name,
         district: district,
         address: address,
         lat: lat,
         lng: lng,
         riskScore: riskScore,
         inspectionCount: inspectionCount,
         flaggedCount: flaggedCount,
         lastInspectedAt: lastInspectedAt,
       );

  /// Returns a shallow copy of this [Store]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Store copyWith({
    Object? id = _Undefined,
    String? name,
    String? district,
    String? address,
    double? lat,
    double? lng,
    double? riskScore,
    int? inspectionCount,
    int? flaggedCount,
    DateTime? lastInspectedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Store(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      district: district ?? this.district,
      address: address ?? this.address,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      riskScore: riskScore ?? this.riskScore,
      inspectionCount: inspectionCount ?? this.inspectionCount,
      flaggedCount: flaggedCount ?? this.flaggedCount,
      lastInspectedAt: lastInspectedAt is _isc.UndefinedSentinel
          ? this.lastInspectedAt
          : lastInspectedAt,
    );
  }
}
