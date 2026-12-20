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
import 'commodity_type.dart' as _iwmnnp84;
import 'import_status.dart' as _if762ra7;
import 'inspection_status.dart' as _io7c4zwf;
import 'label_field.dart' as _inyfkzxy;
import 'outcome.dart' as _i76t1xe4;
import 'premises_type.dart' as _icqhawml;
import 'sticker_obs.dart' as _irppk4sx;
import 'tri_state.dart' as _i5hrkain;

/// One inspection of one pack. Keeps the rule-set version it was judged under.
abstract class Inspection
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Inspection._({
    this.id,
    required this.officerId,
    required this.storeId,
    this.productId,
    required this.imagePath,
    this.imageUrl,
    required this.status,
    this.outcome,
    this.ruleSetVersion,
    this.labelFields,
    this.stickers,
    this.imageUsable,
    this.imageIssue,
    this.packFullyVisible,
    this.categoryGuess,
    this.gtin,
    this.measuredNetQty,
    this.commodity,
    this.premises,
    this.importStatus,
    this.locationText,
    this.ordinaryRetailPackage,
    this.packedBeforeSale,
    this.manufacturerPackerSame,
    this.packageShape,
    this.rawExtractionJson,
    this.promptVersion,
    this.extractionMs,
    required this.createdAt,
  });

  factory Inspection({
    int? id,
    required int officerId,
    required int storeId,
    int? productId,
    required String imagePath,
    String? imageUrl,
    required _io7c4zwf.InspectionStatus status,
    _i76t1xe4.Outcome? outcome,
    int? ruleSetVersion,
    List<_inyfkzxy.LabelField>? labelFields,
    List<_irppk4sx.StickerObs>? stickers,
    bool? imageUsable,
    String? imageIssue,
    bool? packFullyVisible,
    String? categoryGuess,
    String? gtin,
    double? measuredNetQty,
    _iwmnnp84.CommodityType? commodity,
    _icqhawml.PremisesType? premises,
    _if762ra7.ImportStatus? importStatus,
    String? locationText,
    bool? ordinaryRetailPackage,
    _i5hrkain.TriState? packedBeforeSale,
    _i5hrkain.TriState? manufacturerPackerSame,
    String? packageShape,
    String? rawExtractionJson,
    String? promptVersion,
    int? extractionMs,
    required DateTime createdAt,
  }) = _InspectionImpl;

  factory Inspection.fromJson(Map<String, dynamic> jsonSerialization) {
    return Inspection(
      id: jsonSerialization['id'] as int?,
      officerId: jsonSerialization['officerId'] as int,
      storeId: jsonSerialization['storeId'] as int,
      productId: jsonSerialization['productId'] as int?,
      imagePath: jsonSerialization['imagePath'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _io7c4zwf.InspectionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      outcome: jsonSerialization['outcome'] == null
          ? null
          : _i76t1xe4.Outcome.fromJson(
              (jsonSerialization['outcome'] as String),
            ),
      ruleSetVersion: jsonSerialization['ruleSetVersion'] as int?,
      labelFields: jsonSerialization['labelFields'] == null
          ? null
          : _i951cdua.Protocol().deserialize<List<_inyfkzxy.LabelField>>(
              jsonSerialization['labelFields'],
            ),
      stickers: jsonSerialization['stickers'] == null
          ? null
          : _i951cdua.Protocol().deserialize<List<_irppk4sx.StickerObs>>(
              jsonSerialization['stickers'],
            ),
      imageUsable: jsonSerialization['imageUsable'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['imageUsable']),
      imageIssue: jsonSerialization['imageIssue'] as String?,
      packFullyVisible: jsonSerialization['packFullyVisible'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['packFullyVisible'],
            ),
      categoryGuess: jsonSerialization['categoryGuess'] as String?,
      gtin: jsonSerialization['gtin'] as String?,
      measuredNetQty: (jsonSerialization['measuredNetQty'] as num?)?.toDouble(),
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
      rawExtractionJson: jsonSerialization['rawExtractionJson'] as String?,
      promptVersion: jsonSerialization['promptVersion'] as String?,
      extractionMs: jsonSerialization['extractionMs'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int officerId;

  int storeId;

  int? productId;

  String imagePath;

  String? imageUrl;

  _io7c4zwf.InspectionStatus status;

  _i76t1xe4.Outcome? outcome;

  int? ruleSetVersion;

  List<_inyfkzxy.LabelField>? labelFields;

  List<_irppk4sx.StickerObs>? stickers;

  bool? imageUsable;

  String? imageIssue;

  bool? packFullyVisible;

  String? categoryGuess;

  String? gtin;

  /// Weighed net quantity in g or ml, tare removed.
  double? measuredNetQty;

  /// Inspection context captured in Step 1.
  _iwmnnp84.CommodityType? commodity;

  _icqhawml.PremisesType? premises;

  _if762ra7.ImportStatus? importStatus;

  String? locationText;

  bool? ordinaryRetailPackage;

  _i5hrkain.TriState? packedBeforeSale;

  _i5hrkain.TriState? manufacturerPackerSame;

  String? packageShape;

  String? rawExtractionJson;

  String? promptVersion;

  int? extractionMs;

  DateTime createdAt;

  /// Returns a shallow copy of this [Inspection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Inspection copyWith({
    int? id,
    int? officerId,
    int? storeId,
    int? productId,
    String? imagePath,
    String? imageUrl,
    _io7c4zwf.InspectionStatus? status,
    _i76t1xe4.Outcome? outcome,
    int? ruleSetVersion,
    List<_inyfkzxy.LabelField>? labelFields =
        const _isc.$UndefinedList<_inyfkzxy.LabelField>(),
    List<_irppk4sx.StickerObs>? stickers =
        const _isc.$UndefinedList<_irppk4sx.StickerObs>(),
    bool? imageUsable,
    String? imageIssue,
    bool? packFullyVisible,
    String? categoryGuess,
    String? gtin,
    double? measuredNetQty,
    _iwmnnp84.CommodityType? commodity,
    _icqhawml.PremisesType? premises,
    _if762ra7.ImportStatus? importStatus,
    String? locationText,
    bool? ordinaryRetailPackage,
    _i5hrkain.TriState? packedBeforeSale,
    _i5hrkain.TriState? manufacturerPackerSame,
    String? packageShape,
    String? rawExtractionJson,
    String? promptVersion,
    int? extractionMs,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Inspection',
      if (id != null) 'id': id,
      'officerId': officerId,
      'storeId': storeId,
      if (productId != null) 'productId': productId,
      'imagePath': imagePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      if (outcome != null) 'outcome': outcome?.toJson(),
      if (ruleSetVersion != null) 'ruleSetVersion': ruleSetVersion,
      if (labelFields != null)
        'labelFields': labelFields?.toJson(valueToJson: (v) => v.toJson()),
      if (stickers != null)
        'stickers': stickers?.toJson(valueToJson: (v) => v.toJson()),
      if (imageUsable != null) 'imageUsable': imageUsable,
      if (imageIssue != null) 'imageIssue': imageIssue,
      if (packFullyVisible != null) 'packFullyVisible': packFullyVisible,
      if (categoryGuess != null) 'categoryGuess': categoryGuess,
      if (gtin != null) 'gtin': gtin,
      if (measuredNetQty != null) 'measuredNetQty': measuredNetQty,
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
      if (rawExtractionJson != null) 'rawExtractionJson': rawExtractionJson,
      if (promptVersion != null) 'promptVersion': promptVersion,
      if (extractionMs != null) 'extractionMs': extractionMs,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Inspection',
      if (id != null) 'id': id,
      'officerId': officerId,
      'storeId': storeId,
      if (productId != null) 'productId': productId,
      'imagePath': imagePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      if (outcome != null) 'outcome': outcome?.toJson(),
      if (ruleSetVersion != null) 'ruleSetVersion': ruleSetVersion,
      if (labelFields != null)
        'labelFields': labelFields?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (stickers != null)
        'stickers': stickers?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (imageUsable != null) 'imageUsable': imageUsable,
      if (imageIssue != null) 'imageIssue': imageIssue,
      if (packFullyVisible != null) 'packFullyVisible': packFullyVisible,
      if (categoryGuess != null) 'categoryGuess': categoryGuess,
      if (gtin != null) 'gtin': gtin,
      if (measuredNetQty != null) 'measuredNetQty': measuredNetQty,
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
      if (rawExtractionJson != null) 'rawExtractionJson': rawExtractionJson,
      if (promptVersion != null) 'promptVersion': promptVersion,
      if (extractionMs != null) 'extractionMs': extractionMs,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InspectionImpl extends Inspection {
  _InspectionImpl({
    int? id,
    required int officerId,
    required int storeId,
    int? productId,
    required String imagePath,
    String? imageUrl,
    required _io7c4zwf.InspectionStatus status,
    _i76t1xe4.Outcome? outcome,
    int? ruleSetVersion,
    List<_inyfkzxy.LabelField>? labelFields,
    List<_irppk4sx.StickerObs>? stickers,
    bool? imageUsable,
    String? imageIssue,
    bool? packFullyVisible,
    String? categoryGuess,
    String? gtin,
    double? measuredNetQty,
    _iwmnnp84.CommodityType? commodity,
    _icqhawml.PremisesType? premises,
    _if762ra7.ImportStatus? importStatus,
    String? locationText,
    bool? ordinaryRetailPackage,
    _i5hrkain.TriState? packedBeforeSale,
    _i5hrkain.TriState? manufacturerPackerSame,
    String? packageShape,
    String? rawExtractionJson,
    String? promptVersion,
    int? extractionMs,
    required DateTime createdAt,
  }) : super._(
         id: id,
         officerId: officerId,
         storeId: storeId,
         productId: productId,
         imagePath: imagePath,
         imageUrl: imageUrl,
         status: status,
         outcome: outcome,
         ruleSetVersion: ruleSetVersion,
         labelFields: labelFields,
         stickers: stickers,
         imageUsable: imageUsable,
         imageIssue: imageIssue,
         packFullyVisible: packFullyVisible,
         categoryGuess: categoryGuess,
         gtin: gtin,
         measuredNetQty: measuredNetQty,
         commodity: commodity,
         premises: premises,
         importStatus: importStatus,
         locationText: locationText,
         ordinaryRetailPackage: ordinaryRetailPackage,
         packedBeforeSale: packedBeforeSale,
         manufacturerPackerSame: manufacturerPackerSame,
         packageShape: packageShape,
         rawExtractionJson: rawExtractionJson,
         promptVersion: promptVersion,
         extractionMs: extractionMs,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Inspection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Inspection copyWith({
    Object? id = _Undefined,
    int? officerId,
    int? storeId,
    Object? productId = _Undefined,
    String? imagePath,
    Object? imageUrl = _Undefined,
    _io7c4zwf.InspectionStatus? status,
    Object? outcome = _Undefined,
    Object? ruleSetVersion = _Undefined,
    List<_inyfkzxy.LabelField>? labelFields =
        const _isc.$UndefinedList<_inyfkzxy.LabelField>(),
    List<_irppk4sx.StickerObs>? stickers =
        const _isc.$UndefinedList<_irppk4sx.StickerObs>(),
    Object? imageUsable = _Undefined,
    Object? imageIssue = _Undefined,
    Object? packFullyVisible = _Undefined,
    Object? categoryGuess = _Undefined,
    Object? gtin = _Undefined,
    Object? measuredNetQty = _Undefined,
    Object? commodity = _Undefined,
    Object? premises = _Undefined,
    Object? importStatus = _Undefined,
    Object? locationText = _Undefined,
    Object? ordinaryRetailPackage = _Undefined,
    Object? packedBeforeSale = _Undefined,
    Object? manufacturerPackerSame = _Undefined,
    Object? packageShape = _Undefined,
    Object? rawExtractionJson = _Undefined,
    Object? promptVersion = _Undefined,
    Object? extractionMs = _Undefined,
    DateTime? createdAt,
  }) {
    return Inspection(
      id: id is int? ? id : this.id,
      officerId: officerId ?? this.officerId,
      storeId: storeId ?? this.storeId,
      productId: productId is int? ? productId : this.productId,
      imagePath: imagePath ?? this.imagePath,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      outcome: outcome is _i76t1xe4.Outcome? ? outcome : this.outcome,
      ruleSetVersion: ruleSetVersion is int?
          ? ruleSetVersion
          : this.ruleSetVersion,
      labelFields: labelFields is _isc.UndefinedSentinel
          ? this.labelFields?.map((e0) => e0.copyWith()).toList()
          : labelFields,
      stickers: stickers is _isc.UndefinedSentinel
          ? this.stickers?.map((e0) => e0.copyWith()).toList()
          : stickers,
      imageUsable: imageUsable is bool? ? imageUsable : this.imageUsable,
      imageIssue: imageIssue is String? ? imageIssue : this.imageIssue,
      packFullyVisible: packFullyVisible is bool?
          ? packFullyVisible
          : this.packFullyVisible,
      categoryGuess: categoryGuess is String?
          ? categoryGuess
          : this.categoryGuess,
      gtin: gtin is String? ? gtin : this.gtin,
      measuredNetQty: measuredNetQty is double?
          ? measuredNetQty
          : this.measuredNetQty,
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
      rawExtractionJson: rawExtractionJson is String?
          ? rawExtractionJson
          : this.rawExtractionJson,
      promptVersion: promptVersion is String?
          ? promptVersion
          : this.promptVersion,
      extractionMs: extractionMs is int? ? extractionMs : this.extractionMs,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
