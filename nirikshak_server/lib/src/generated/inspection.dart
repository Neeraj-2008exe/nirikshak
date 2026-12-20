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
import 'dart:async' as _ida;
import 'package:nirikshak_server/src/generated/protocol.dart' as _il83bztc;
import 'package:serverpod/serverpod.dart' as _is;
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
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _il83bztc.Protocol().deserialize<List<_inyfkzxy.LabelField>>(
              jsonSerialization['labelFields'],
            ),
      stickers: jsonSerialization['stickers'] == null
          ? null
          : _il83bztc.Protocol().deserialize<List<_irppk4sx.StickerObs>>(
              jsonSerialization['stickers'],
            ),
      imageUsable: jsonSerialization['imageUsable'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['imageUsable']),
      imageIssue: jsonSerialization['imageIssue'] as String?,
      packFullyVisible: jsonSerialization['packFullyVisible'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = InspectionTable();

  static const db = InspectionRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Inspection]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
        const _is.$UndefinedList<_inyfkzxy.LabelField>(),
    List<_irppk4sx.StickerObs>? stickers =
        const _is.$UndefinedList<_irppk4sx.StickerObs>(),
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

  static InspectionInclude include() {
    return InspectionInclude._();
  }

  static InspectionIncludeList includeList({
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    InspectionInclude? include,
  }) {
    return InspectionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
        const _is.$UndefinedList<_inyfkzxy.LabelField>(),
    List<_irppk4sx.StickerObs>? stickers =
        const _is.$UndefinedList<_irppk4sx.StickerObs>(),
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
      labelFields: labelFields is _is.UndefinedSentinel
          ? this.labelFields?.map((e0) => e0.copyWith()).toList()
          : labelFields,
      stickers: stickers is _is.UndefinedSentinel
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

class InspectionUpdateTable extends _is.UpdateTable<InspectionTable> {
  InspectionUpdateTable(super.table);

  _is.ColumnValue<int, int> officerId(int value) => _is.ColumnValue(
    table.officerId,
    value,
  );

  _is.ColumnValue<int, int> storeId(int value) => _is.ColumnValue(
    table.storeId,
    value,
  );

  _is.ColumnValue<int, int> productId(int? value) => _is.ColumnValue(
    table.productId,
    value,
  );

  _is.ColumnValue<String, String> imagePath(String value) => _is.ColumnValue(
    table.imagePath,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<_io7c4zwf.InspectionStatus, _io7c4zwf.InspectionStatus>
  status(_io7c4zwf.InspectionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_i76t1xe4.Outcome, _i76t1xe4.Outcome> outcome(
    _i76t1xe4.Outcome? value,
  ) => _is.ColumnValue(
    table.outcome,
    value,
  );

  _is.ColumnValue<int, int> ruleSetVersion(int? value) => _is.ColumnValue(
    table.ruleSetVersion,
    value,
  );

  _is.ColumnValue<List<_inyfkzxy.LabelField>, List<_inyfkzxy.LabelField>>
  labelFields(List<_inyfkzxy.LabelField>? value) => _is.ColumnValue(
    table.labelFields,
    value,
  );

  _is.ColumnValue<List<_irppk4sx.StickerObs>, List<_irppk4sx.StickerObs>>
  stickers(List<_irppk4sx.StickerObs>? value) => _is.ColumnValue(
    table.stickers,
    value,
  );

  _is.ColumnValue<bool, bool> imageUsable(bool? value) => _is.ColumnValue(
    table.imageUsable,
    value,
  );

  _is.ColumnValue<String, String> imageIssue(String? value) => _is.ColumnValue(
    table.imageIssue,
    value,
  );

  _is.ColumnValue<bool, bool> packFullyVisible(bool? value) => _is.ColumnValue(
    table.packFullyVisible,
    value,
  );

  _is.ColumnValue<String, String> categoryGuess(String? value) =>
      _is.ColumnValue(
        table.categoryGuess,
        value,
      );

  _is.ColumnValue<String, String> gtin(String? value) => _is.ColumnValue(
    table.gtin,
    value,
  );

  _is.ColumnValue<double, double> measuredNetQty(double? value) =>
      _is.ColumnValue(
        table.measuredNetQty,
        value,
      );

  _is.ColumnValue<_iwmnnp84.CommodityType, _iwmnnp84.CommodityType> commodity(
    _iwmnnp84.CommodityType? value,
  ) => _is.ColumnValue(
    table.commodity,
    value,
  );

  _is.ColumnValue<_icqhawml.PremisesType, _icqhawml.PremisesType> premises(
    _icqhawml.PremisesType? value,
  ) => _is.ColumnValue(
    table.premises,
    value,
  );

  _is.ColumnValue<_if762ra7.ImportStatus, _if762ra7.ImportStatus> importStatus(
    _if762ra7.ImportStatus? value,
  ) => _is.ColumnValue(
    table.importStatus,
    value,
  );

  _is.ColumnValue<String, String> locationText(String? value) =>
      _is.ColumnValue(
        table.locationText,
        value,
      );

  _is.ColumnValue<bool, bool> ordinaryRetailPackage(bool? value) =>
      _is.ColumnValue(
        table.ordinaryRetailPackage,
        value,
      );

  _is.ColumnValue<_i5hrkain.TriState, _i5hrkain.TriState> packedBeforeSale(
    _i5hrkain.TriState? value,
  ) => _is.ColumnValue(
    table.packedBeforeSale,
    value,
  );

  _is.ColumnValue<_i5hrkain.TriState, _i5hrkain.TriState>
  manufacturerPackerSame(_i5hrkain.TriState? value) => _is.ColumnValue(
    table.manufacturerPackerSame,
    value,
  );

  _is.ColumnValue<String, String> packageShape(String? value) =>
      _is.ColumnValue(
        table.packageShape,
        value,
      );

  _is.ColumnValue<String, String> rawExtractionJson(String? value) =>
      _is.ColumnValue(
        table.rawExtractionJson,
        value,
      );

  _is.ColumnValue<String, String> promptVersion(String? value) =>
      _is.ColumnValue(
        table.promptVersion,
        value,
      );

  _is.ColumnValue<int, int> extractionMs(int? value) => _is.ColumnValue(
    table.extractionMs,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class InspectionTable extends _is.Table<int?> {
  InspectionTable({super.tableRelation}) : super(tableName: 'inspection') {
    updateTable = InspectionUpdateTable(this);
    officerId = _is.ColumnInt(
      'officerId',
      this,
    );
    storeId = _is.ColumnInt(
      'storeId',
      this,
    );
    productId = _is.ColumnInt(
      'productId',
      this,
    );
    imagePath = _is.ColumnString(
      'imagePath',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    outcome = _is.ColumnEnum(
      'outcome',
      this,
      _is.EnumSerialization.byName,
    );
    ruleSetVersion = _is.ColumnInt(
      'ruleSetVersion',
      this,
    );
    labelFields = _is.ColumnSerializable<List<_inyfkzxy.LabelField>>(
      'labelFields',
      this,
    );
    stickers = _is.ColumnSerializable<List<_irppk4sx.StickerObs>>(
      'stickers',
      this,
    );
    imageUsable = _is.ColumnBool(
      'imageUsable',
      this,
    );
    imageIssue = _is.ColumnString(
      'imageIssue',
      this,
    );
    packFullyVisible = _is.ColumnBool(
      'packFullyVisible',
      this,
    );
    categoryGuess = _is.ColumnString(
      'categoryGuess',
      this,
    );
    gtin = _is.ColumnString(
      'gtin',
      this,
    );
    measuredNetQty = _is.ColumnDouble(
      'measuredNetQty',
      this,
    );
    commodity = _is.ColumnEnum(
      'commodity',
      this,
      _is.EnumSerialization.byName,
    );
    premises = _is.ColumnEnum(
      'premises',
      this,
      _is.EnumSerialization.byName,
    );
    importStatus = _is.ColumnEnum(
      'importStatus',
      this,
      _is.EnumSerialization.byName,
    );
    locationText = _is.ColumnString(
      'locationText',
      this,
    );
    ordinaryRetailPackage = _is.ColumnBool(
      'ordinaryRetailPackage',
      this,
    );
    packedBeforeSale = _is.ColumnEnum(
      'packedBeforeSale',
      this,
      _is.EnumSerialization.byName,
    );
    manufacturerPackerSame = _is.ColumnEnum(
      'manufacturerPackerSame',
      this,
      _is.EnumSerialization.byName,
    );
    packageShape = _is.ColumnString(
      'packageShape',
      this,
    );
    rawExtractionJson = _is.ColumnString(
      'rawExtractionJson',
      this,
    );
    promptVersion = _is.ColumnString(
      'promptVersion',
      this,
    );
    extractionMs = _is.ColumnInt(
      'extractionMs',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final InspectionUpdateTable updateTable;

  late final _is.ColumnInt officerId;

  late final _is.ColumnInt storeId;

  late final _is.ColumnInt productId;

  late final _is.ColumnString imagePath;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnEnum<_io7c4zwf.InspectionStatus> status;

  late final _is.ColumnEnum<_i76t1xe4.Outcome> outcome;

  late final _is.ColumnInt ruleSetVersion;

  late final _is.ColumnSerializable<List<_inyfkzxy.LabelField>> labelFields;

  late final _is.ColumnSerializable<List<_irppk4sx.StickerObs>> stickers;

  late final _is.ColumnBool imageUsable;

  late final _is.ColumnString imageIssue;

  late final _is.ColumnBool packFullyVisible;

  late final _is.ColumnString categoryGuess;

  late final _is.ColumnString gtin;

  /// Weighed net quantity in g or ml, tare removed.
  late final _is.ColumnDouble measuredNetQty;

  /// Inspection context captured in Step 1.
  late final _is.ColumnEnum<_iwmnnp84.CommodityType> commodity;

  late final _is.ColumnEnum<_icqhawml.PremisesType> premises;

  late final _is.ColumnEnum<_if762ra7.ImportStatus> importStatus;

  late final _is.ColumnString locationText;

  late final _is.ColumnBool ordinaryRetailPackage;

  late final _is.ColumnEnum<_i5hrkain.TriState> packedBeforeSale;

  late final _is.ColumnEnum<_i5hrkain.TriState> manufacturerPackerSame;

  late final _is.ColumnString packageShape;

  late final _is.ColumnString rawExtractionJson;

  late final _is.ColumnString promptVersion;

  late final _is.ColumnInt extractionMs;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    officerId,
    storeId,
    productId,
    imagePath,
    imageUrl,
    status,
    outcome,
    ruleSetVersion,
    labelFields,
    stickers,
    imageUsable,
    imageIssue,
    packFullyVisible,
    categoryGuess,
    gtin,
    measuredNetQty,
    commodity,
    premises,
    importStatus,
    locationText,
    ordinaryRetailPackage,
    packedBeforeSale,
    manufacturerPackerSame,
    packageShape,
    rawExtractionJson,
    promptVersion,
    extractionMs,
    createdAt,
  ];
}

class InspectionInclude extends _is.IncludeObject {
  InspectionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Inspection.t;
}

class InspectionIncludeList extends _is.IncludeList {
  InspectionIncludeList._({
    _is.WhereExpressionBuilder<InspectionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Inspection.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Inspection.t;
}

class InspectionRepository {
  const InspectionRepository._();

  /// Returns a list of [Inspection]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Inspection>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Inspection>(
      where: where?.call(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Inspection]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Inspection.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Inspection>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Inspection>(
      where: where?.call(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Inspection] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Inspection?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Inspection>(
      where: where?.call(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Inspection] by its [id] or null if no such row exists.
  Future<Inspection?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Inspection>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Inspection]s in the list and returns the inserted rows.
  ///
  /// The returned [Inspection]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> insert(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Inspection>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Inspection] and returns the inserted row.
  ///
  /// The returned [Inspection] will have its `id` field set.
  Future<Inspection> insertRow(
    _is.DatabaseSession session,
    Inspection row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Inspection>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Inspection]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Inspection]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> upsert(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    required _is.ColumnSelections<InspectionTable> conflictColumns,
    _is.ColumnSelections<InspectionTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Inspection>(
      rows,
      conflictColumns: conflictColumns(Inspection.t),
      updateColumns: updateColumns?.call(Inspection.t),
      updateWhere: updateWhere?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Inspection] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Inspection] will have its `id` field set.
  Future<Inspection?> upsertRow(
    _is.DatabaseSession session,
    Inspection row, {
    required _is.ColumnSelections<InspectionTable> conflictColumns,
    _is.ColumnSelections<InspectionTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Inspection>(
      row,
      conflictColumns: conflictColumns(Inspection.t),
      updateColumns: updateColumns?.call(Inspection.t),
      updateWhere: updateWhere?.call(Inspection.t),
      transaction: transaction,
    );
  }

  /// Updates all [Inspection]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> update(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    _is.ColumnSelections<InspectionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Inspection>(
      rows,
      columns: columns?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Inspection]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Inspection> updateRow(
    _is.DatabaseSession session,
    Inspection row, {
    _is.ColumnSelections<InspectionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Inspection>(
      row,
      columns: columns?.call(Inspection.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Inspection] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Inspection?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InspectionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Inspection>(
      id,
      columnValues: columnValues(Inspection.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Inspection]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InspectionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<InspectionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Inspection>(
      columnValues: columnValues(Inspection.t.updateTable),
      where: where(Inspection.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Inspection]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> delete(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Inspection>(
      rows,
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Inspection].
  Future<Inspection> deleteRow(
    _is.DatabaseSession session,
    Inspection row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Inspection>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectionTable> where,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Inspection>(
      where: where(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Inspection>(
      where: where?.call(Inspection.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Inspection] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Inspection>(
      where: where(Inspection.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
