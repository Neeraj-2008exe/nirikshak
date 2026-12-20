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
import 'commodity_type.dart' as _iwmnnp84;
import 'import_status.dart' as _if762ra7;
import 'premises_type.dart' as _icqhawml;
import 'tri_state.dart' as _i5hrkain;

/// Context captured by the officer before photographing the pack.
abstract class InspectionContext
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InspectionContext._({
    this.commodity,
    this.premises,
    this.importStatus,
    this.locationText,
    this.ordinaryRetailPackage,
    this.packedBeforeSale,
    this.manufacturerPackerSame,
    this.packageShape,
  });

  factory InspectionContext({
    _iwmnnp84.CommodityType? commodity,
    _icqhawml.PremisesType? premises,
    _if762ra7.ImportStatus? importStatus,
    String? locationText,
    bool? ordinaryRetailPackage,
    _i5hrkain.TriState? packedBeforeSale,
    _i5hrkain.TriState? manufacturerPackerSame,
    String? packageShape,
  }) = _InspectionContextImpl;

  factory InspectionContext.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectionContext(
      commodity: jsonSerialization['commodity'] == null
          ? null
          : _iwmnnp84.CommodityType.fromJson(
              (jsonSerialization['commodity'] as String),
            ),
      premises: jsonSerialization['premises'] == null
          ? null
          : _icqhawml.PremisesType.fromJson(
              (jsonSerialization['premises'] as String),
            ),
      importStatus: jsonSerialization['importStatus'] == null
          ? null
          : _if762ra7.ImportStatus.fromJson(
              (jsonSerialization['importStatus'] as String),
            ),
      locationText: jsonSerialization['locationText'] as String?,
      ordinaryRetailPackage: jsonSerialization['ordinaryRetailPackage'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['ordinaryRetailPackage'],
            ),
      packedBeforeSale: jsonSerialization['packedBeforeSale'] == null
          ? null
          : _i5hrkain.TriState.fromJson(
              (jsonSerialization['packedBeforeSale'] as String),
            ),
      manufacturerPackerSame:
          jsonSerialization['manufacturerPackerSame'] == null
          ? null
          : _i5hrkain.TriState.fromJson(
              (jsonSerialization['manufacturerPackerSame'] as String),
            ),
      packageShape: jsonSerialization['packageShape'] as String?,
    );
  }

  _iwmnnp84.CommodityType? commodity;

  _icqhawml.PremisesType? premises;

  _if762ra7.ImportStatus? importStatus;

  String? locationText;

  bool? ordinaryRetailPackage;

  _i5hrkain.TriState? packedBeforeSale;

  _i5hrkain.TriState? manufacturerPackerSame;

  String? packageShape;

  /// Returns a shallow copy of this [InspectionContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InspectionContext copyWith({
    _iwmnnp84.CommodityType? commodity,
    _icqhawml.PremisesType? premises,
    _if762ra7.ImportStatus? importStatus,
    String? locationText,
    bool? ordinaryRetailPackage,
    _i5hrkain.TriState? packedBeforeSale,
    _i5hrkain.TriState? manufacturerPackerSame,
    String? packageShape,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectionContext',
      if (commodity != null) 'commodity': commodity?.toJson(),
      if (premises != null) 'premises': premises?.toJson(),
      if (importStatus != null) 'importStatus': importStatus?.toJson(),
      if (locationText != null) 'locationText': locationText,
      if (ordinaryRetailPackage != null)
        'ordinaryRetailPackage': ordinaryRetailPackage,
      if (packedBeforeSale != null)
        'packedBeforeSale': packedBeforeSale?.toJson(),
      if (manufacturerPackerSame != null)
        'manufacturerPackerSame': manufacturerPackerSame?.toJson(),
      if (packageShape != null) 'packageShape': packageShape,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectionContext',
      if (commodity != null) 'commodity': commodity?.toJson(),
      if (premises != null) 'premises': premises?.toJson(),
      if (importStatus != null) 'importStatus': importStatus?.toJson(),
      if (locationText != null) 'locationText': locationText,
      if (ordinaryRetailPackage != null)
        'ordinaryRetailPackage': ordinaryRetailPackage,
      if (packedBeforeSale != null)
        'packedBeforeSale': packedBeforeSale?.toJson(),
      if (manufacturerPackerSame != null)
        'manufacturerPackerSame': manufacturerPackerSame?.toJson(),
      if (packageShape != null) 'packageShape': packageShape,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InspectionContextImpl extends InspectionContext {
  _InspectionContextImpl({
    _iwmnnp84.CommodityType? commodity,
    _icqhawml.PremisesType? premises,
    _if762ra7.ImportStatus? importStatus,
    String? locationText,
    bool? ordinaryRetailPackage,
    _i5hrkain.TriState? packedBeforeSale,
    _i5hrkain.TriState? manufacturerPackerSame,
    String? packageShape,
  }) : super._(
         commodity: commodity,
         premises: premises,
         importStatus: importStatus,
         locationText: locationText,
         ordinaryRetailPackage: ordinaryRetailPackage,
         packedBeforeSale: packedBeforeSale,
         manufacturerPackerSame: manufacturerPackerSame,
         packageShape: packageShape,
       );

  /// Returns a shallow copy of this [InspectionContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InspectionContext copyWith({
    Object? commodity = _Undefined,
    Object? premises = _Undefined,
    Object? importStatus = _Undefined,
    Object? locationText = _Undefined,
    Object? ordinaryRetailPackage = _Undefined,
    Object? packedBeforeSale = _Undefined,
    Object? manufacturerPackerSame = _Undefined,
    Object? packageShape = _Undefined,
  }) {
    return InspectionContext(
      commodity: commodity is _iwmnnp84.CommodityType?
          ? commodity
          : this.commodity,
      premises: premises is _icqhawml.PremisesType? ? premises : this.premises,
      importStatus: importStatus is _if762ra7.ImportStatus?
          ? importStatus
          : this.importStatus,
      locationText: locationText is String? ? locationText : this.locationText,
      ordinaryRetailPackage: ordinaryRetailPackage is bool?
          ? ordinaryRetailPackage
          : this.ordinaryRetailPackage,
      packedBeforeSale: packedBeforeSale is _i5hrkain.TriState?
          ? packedBeforeSale
          : this.packedBeforeSale,
      manufacturerPackerSame: manufacturerPackerSame is _i5hrkain.TriState?
          ? manufacturerPackerSame
          : this.manufacturerPackerSame,
      packageShape: packageShape is String? ? packageShape : this.packageShape,
    );
  }
}
