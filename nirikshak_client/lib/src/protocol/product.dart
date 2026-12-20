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

/// Seeded GTIN registry (future: GS1 DataKart).
abstract class Product
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Product._({
    this.id,
    required this.gtin,
    required this.brand,
    required this.genericName,
    required this.declaredNetQty,
    required this.unit,
    required this.referenceMrp,
    required this.manufacturer,
  });

  factory Product({
    int? id,
    required String gtin,
    required String brand,
    required String genericName,
    required double declaredNetQty,
    required String unit,
    required double referenceMrp,
    required String manufacturer,
  }) = _ProductImpl;

  factory Product.fromJson(Map<String, dynamic> jsonSerialization) {
    return Product(
      id: jsonSerialization['id'] as int?,
      gtin: jsonSerialization['gtin'] as String,
      brand: jsonSerialization['brand'] as String,
      genericName: jsonSerialization['genericName'] as String,
      declaredNetQty: (jsonSerialization['declaredNetQty'] as num).toDouble(),
      unit: jsonSerialization['unit'] as String,
      referenceMrp: (jsonSerialization['referenceMrp'] as num).toDouble(),
      manufacturer: jsonSerialization['manufacturer'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String gtin;

  String brand;

  String genericName;

  /// Declared net quantity in g or ml.
  double declaredNetQty;

  String unit;

  double referenceMrp;

  String manufacturer;

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Product copyWith({
    int? id,
    String? gtin,
    String? brand,
    String? genericName,
    double? declaredNetQty,
    String? unit,
    double? referenceMrp,
    String? manufacturer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Product',
      if (id != null) 'id': id,
      'gtin': gtin,
      'brand': brand,
      'genericName': genericName,
      'declaredNetQty': declaredNetQty,
      'unit': unit,
      'referenceMrp': referenceMrp,
      'manufacturer': manufacturer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Product',
      if (id != null) 'id': id,
      'gtin': gtin,
      'brand': brand,
      'genericName': genericName,
      'declaredNetQty': declaredNetQty,
      'unit': unit,
      'referenceMrp': referenceMrp,
      'manufacturer': manufacturer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductImpl extends Product {
  _ProductImpl({
    int? id,
    required String gtin,
    required String brand,
    required String genericName,
    required double declaredNetQty,
    required String unit,
    required double referenceMrp,
    required String manufacturer,
  }) : super._(
         id: id,
         gtin: gtin,
         brand: brand,
         genericName: genericName,
         declaredNetQty: declaredNetQty,
         unit: unit,
         referenceMrp: referenceMrp,
         manufacturer: manufacturer,
       );

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Product copyWith({
    Object? id = _Undefined,
    String? gtin,
    String? brand,
    String? genericName,
    double? declaredNetQty,
    String? unit,
    double? referenceMrp,
    String? manufacturer,
  }) {
    return Product(
      id: id is int? ? id : this.id,
      gtin: gtin ?? this.gtin,
      brand: brand ?? this.brand,
      genericName: genericName ?? this.genericName,
      declaredNetQty: declaredNetQty ?? this.declaredNetQty,
      unit: unit ?? this.unit,
      referenceMrp: referenceMrp ?? this.referenceMrp,
      manufacturer: manufacturer ?? this.manufacturer,
    );
  }
}
