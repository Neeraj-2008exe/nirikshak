/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:nirikshak_server/src/generated/inspection_event.dart'
    as _ii4szvxt;
import 'package:nirikshak_server/src/generated/inspection_photo.dart'
    as _iatygudr;
import 'package:nirikshak_server/src/generated/label_field.dart' as _i1xjbdwd;
import 'package:nirikshak_server/src/generated/photo_kind.dart' as _ixhi8dh4;
import 'package:nirikshak_server/src/generated/photo_surface.dart' as _ig8fn843;
import 'package:nirikshak_server/src/generated/repeat_offender.dart'
    as _ii8u9lef;
import 'package:nirikshak_server/src/generated/rule_set.dart' as _ic4d1ira;
import 'package:nirikshak_server/src/generated/store.dart' as _iyay81vb;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'commodity_type.dart' as _iwmnnp84;
import 'coverage_status.dart' as _ie3wog8x;
import 'field_status.dart' as _iivhpjqb;
import 'finding.dart' as _ie5lzlvp;
import 'import_status.dart' as _if762ra7;
import 'inspection.dart' as _iuwlgp2x;
import 'inspection_context.dart' as _i8rxsq7o;
import 'inspection_event.dart' as _ii6uqfwq;
import 'inspection_photo.dart' as _i8ypdqg6;
import 'inspection_result.dart' as _im8pcnbl;
import 'inspection_status.dart' as _io7c4zwf;
import 'label_field.dart' as _inyfkzxy;
import 'not_an_officer_exception.dart' as _ilp19mk0;
import 'officer.dart' as _i8p143l9;
import 'officer_role.dart' as _i45i35ri;
import 'outcome.dart' as _i76t1xe4;
import 'photo_kind.dart' as _i64x7hb7;
import 'photo_surface.dart' as _ihcep1yn;
import 'premises_type.dart' as _icqhawml;
import 'product.dart' as _i8ctgxfn;
import 'repeat_offender.dart' as _ip498y4e;
import 'rule_def.dart' as _ikp19qr5;
import 'rule_set.dart' as _i5196xe9;
import 'sticker_obs.dart' as _irppk4sx;
import 'store.dart' as _ixrn3cz3;
import 'tri_state.dart' as _i5hrkain;
import 'upload_ticket.dart' as _in1yelte;
export 'commodity_type.dart';
export 'coverage_status.dart';
export 'field_status.dart';
export 'finding.dart';
export 'import_status.dart';
export 'inspection.dart';
export 'inspection_context.dart';
export 'inspection_event.dart';
export 'inspection_photo.dart';
export 'inspection_result.dart';
export 'inspection_status.dart';
export 'label_field.dart';
export 'not_an_officer_exception.dart';
export 'officer.dart';
export 'officer_role.dart';
export 'outcome.dart';
export 'photo_kind.dart';
export 'photo_surface.dart';
export 'premises_type.dart';
export 'product.dart';
export 'repeat_offender.dart';
export 'rule_def.dart';
export 'rule_set.dart';
export 'sticker_obs.dart';
export 'store.dart';
export 'tri_state.dart';
export 'upload_ticket.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iwmnnp84.CommodityType>,
          _is.getType<_ie3wog8x.CoverageStatus>,
          _is.getType<_iivhpjqb.FieldStatus>,
          _is.getType<_ie5lzlvp.Finding>,
          _is.getType<_if762ra7.ImportStatus>,
          _is.getType<_iuwlgp2x.Inspection>,
          _is.getType<_i8rxsq7o.InspectionContext>,
          _is.getType<_ii6uqfwq.InspectionEvent>,
          _is.getType<_i8ypdqg6.InspectionPhoto>,
          _is.getType<_im8pcnbl.InspectionResult>,
          _is.getType<_io7c4zwf.InspectionStatus>,
          _is.getType<_inyfkzxy.LabelField>,
          _is.getType<_ilp19mk0.NotAnOfficerException>,
          _is.getType<_i8p143l9.Officer>,
          _is.getType<_i45i35ri.OfficerRole>,
          _is.getType<_i76t1xe4.Outcome>,
          _is.getType<_i64x7hb7.PhotoKind>,
          _is.getType<_ihcep1yn.PhotoSurface>,
          _is.getType<_icqhawml.PremisesType>,
          _is.getType<_i8ctgxfn.Product>,
          _is.getType<_ip498y4e.RepeatOffender>,
          _is.getType<_ikp19qr5.RuleDef>,
          _is.getType<_i5196xe9.RuleSet>,
          _is.getType<_irppk4sx.StickerObs>,
          _is.getType<_ixrn3cz3.Store>,
          _is.getType<_i5hrkain.TriState>,
          _is.getType<_in1yelte.UploadTicket>,
          _is.getType<_iwmnnp84.CommodityType?>,
          _is.getType<_ie3wog8x.CoverageStatus?>,
          _is.getType<_iivhpjqb.FieldStatus?>,
          _is.getType<_ie5lzlvp.Finding?>,
          _is.getType<_if762ra7.ImportStatus?>,
          _is.getType<_iuwlgp2x.Inspection?>,
          _is.getType<_i8rxsq7o.InspectionContext?>,
          _is.getType<_ii6uqfwq.InspectionEvent?>,
          _is.getType<_i8ypdqg6.InspectionPhoto?>,
          _is.getType<_im8pcnbl.InspectionResult?>,
          _is.getType<_io7c4zwf.InspectionStatus?>,
          _is.getType<_inyfkzxy.LabelField?>,
          _is.getType<_ilp19mk0.NotAnOfficerException?>,
          _is.getType<_i8p143l9.Officer?>,
          _is.getType<_i45i35ri.OfficerRole?>,
          _is.getType<_i76t1xe4.Outcome?>,
          _is.getType<_i64x7hb7.PhotoKind?>,
          _is.getType<_ihcep1yn.PhotoSurface?>,
          _is.getType<_icqhawml.PremisesType?>,
          _is.getType<_i8ctgxfn.Product?>,
          _is.getType<_ip498y4e.RepeatOffender?>,
          _is.getType<_ikp19qr5.RuleDef?>,
          _is.getType<_i5196xe9.RuleSet?>,
          _is.getType<_irppk4sx.StickerObs?>,
          _is.getType<_ixrn3cz3.Store?>,
          _is.getType<_i5hrkain.TriState?>,
          _is.getType<_in1yelte.UploadTicket?>,
          _is.getType<List<_inyfkzxy.LabelField>>,
          _is.getType<List<_inyfkzxy.LabelField>?>,
          _is.getType<List<_irppk4sx.StickerObs>>,
          _is.getType<List<_irppk4sx.StickerObs>?>,
          _is.getType<List<String>>,
          _is.getType<List<_ie5lzlvp.Finding>>,
          _is.getType<List<_i8ypdqg6.InspectionPhoto>>,
          _is.getType<List<_i8ypdqg6.InspectionPhoto>?>,
          _is.getType<List<_ikp19qr5.RuleDef>>,
          _is.getType<List<_ikp19qr5.RuleDef>?>,
          _is.getType<List<_iyay81vb.Store>>,
          _is.getType<List<_ii8u9lef.RepeatOffender>>,
          _is.getType<List<_idt.ByteData>>,
          _is.getType<List<_ig8fn843.PhotoSurface>>,
          _is.getType<List<_ixhi8dh4.PhotoKind>>,
          _is.getType<List<_iatygudr.InspectionPhoto>>,
          _is.getType<List<_i1xjbdwd.LabelField>>,
          _is.getType<List<_ii4szvxt.InspectionEvent>>,
          _is.getType<List<_ic4d1ira.RuleSet>>,
          _is.getType<Map<String, String>>,
          _is.getType<Map<String, bool>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'CommodityType',
          'CoverageStatus',
          'FieldStatus',
          'Finding',
          'ImportStatus',
          'Inspection',
          'InspectionContext',
          'InspectionEvent',
          'InspectionPhoto',
          'InspectionResult',
          'InspectionStatus',
          'LabelField',
          'NotAnOfficerException',
          'Officer',
          'OfficerRole',
          'Outcome',
          'PhotoKind',
          'PhotoSurface',
          'PremisesType',
          'Product',
          'RepeatOffender',
          'RuleDef',
          'RuleSet',
          'StickerObs',
          'Store',
          'TriState',
          'UploadTicket',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'finding',
      dartName: 'Finding',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'inspectionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ruleCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'legalRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Outcome',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'retakeHint',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'advisory',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'coverage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:CoverageStatus?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'finding_fk_0',
          columns: ['inspectionId'],
          referenceTable: 'inspection',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'inspection',
      dartName: 'Inspection',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'officerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'storeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'imagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InspectionStatus',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:Outcome?',
        ),
        _isp.ColumnDefinition(
          name: 'ruleSetVersion',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'labelFields',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:LabelField>?',
        ),
        _isp.ColumnDefinition(
          name: 'stickers',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:StickerObs>?',
        ),
        _isp.ColumnDefinition(
          name: 'imageUsable',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'imageIssue',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'packFullyVisible',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'categoryGuess',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'gtin',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'measuredNetQty',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'commodity',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:CommodityType?',
        ),
        _isp.ColumnDefinition(
          name: 'premises',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:PremisesType?',
        ),
        _isp.ColumnDefinition(
          name: 'importStatus',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:ImportStatus?',
        ),
        _isp.ColumnDefinition(
          name: 'locationText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'ordinaryRetailPackage',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'packedBeforeSale',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:TriState?',
        ),
        _isp.ColumnDefinition(
          name: 'manufacturerPackerSame',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:TriState?',
        ),
        _isp.ColumnDefinition(
          name: 'packageShape',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rawExtractionJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'promptVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'extractionMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'inspection_fk_0',
          columns: ['officerId'],
          referenceTable: 'officer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'inspection_fk_1',
          columns: ['storeId'],
          referenceTable: 'store',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'inspection_fk_2',
          columns: ['productId'],
          referenceTable: 'product',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'insp_store_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'insp_outcome_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'outcome',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'inspection_photo',
      dartName: 'InspectionPhoto',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'inspectionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'surface',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PhotoSurface',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PhotoKind',
        ),
        _isp.ColumnDefinition(
          name: 'imagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'inspection_photo_fk_0',
          columns: ['inspectionId'],
          referenceTable: 'inspection',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'insp_photo_insp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inspectionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'photoIndex',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'officer',
      dartName: 'Officer',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OfficerRole',
        ),
        _isp.ColumnDefinition(
          name: 'district',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'officer_auth_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'officer_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'product',
      dartName: 'Product',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'gtin',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'brand',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'genericName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'declaredNetQty',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'referenceMrp',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'manufacturer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'product_gtin_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'gtin',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'rule_def',
      dartName: 'RuleDef',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ruleSetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'legalRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'paramsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'enabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'rule_def_fk_0',
          columns: ['ruleSetId'],
          referenceTable: 'rule_set',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'rule_set',
      dartName: 'RuleSet',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'publishedBy',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ruleset_version_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'version',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'store',
      dartName: 'Store',
      schema: 'public',
      module: 'nirikshak',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'district',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'address',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'lat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'lng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'riskScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'inspectionCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'flaggedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'lastInspectedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'store_district_risk_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'district',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riskScore',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iwmnnp84.CommodityType) {
      return _iwmnnp84.CommodityType.fromJson(data) as T;
    }
    if (t == _ie3wog8x.CoverageStatus) {
      return _ie3wog8x.CoverageStatus.fromJson(data) as T;
    }
    if (t == _iivhpjqb.FieldStatus) {
      return _iivhpjqb.FieldStatus.fromJson(data) as T;
    }
    if (t == _ie5lzlvp.Finding) {
      return _ie5lzlvp.Finding.fromJson(data) as T;
    }
    if (t == _if762ra7.ImportStatus) {
      return _if762ra7.ImportStatus.fromJson(data) as T;
    }
    if (t == _iuwlgp2x.Inspection) {
      return _iuwlgp2x.Inspection.fromJson(data) as T;
    }
    if (t == _i8rxsq7o.InspectionContext) {
      return _i8rxsq7o.InspectionContext.fromJson(data) as T;
    }
    if (t == _ii6uqfwq.InspectionEvent) {
      return _ii6uqfwq.InspectionEvent.fromJson(data) as T;
    }
    if (t == _i8ypdqg6.InspectionPhoto) {
      return _i8ypdqg6.InspectionPhoto.fromJson(data) as T;
    }
    if (t == _im8pcnbl.InspectionResult) {
      return _im8pcnbl.InspectionResult.fromJson(data) as T;
    }
    if (t == _io7c4zwf.InspectionStatus) {
      return _io7c4zwf.InspectionStatus.fromJson(data) as T;
    }
    if (t == _inyfkzxy.LabelField) {
      return _inyfkzxy.LabelField.fromJson(data) as T;
    }
    if (t == _ilp19mk0.NotAnOfficerException) {
      return _ilp19mk0.NotAnOfficerException.fromJson(data) as T;
    }
    if (t == _i8p143l9.Officer) {
      return _i8p143l9.Officer.fromJson(data) as T;
    }
    if (t == _i45i35ri.OfficerRole) {
      return _i45i35ri.OfficerRole.fromJson(data) as T;
    }
    if (t == _i76t1xe4.Outcome) {
      return _i76t1xe4.Outcome.fromJson(data) as T;
    }
    if (t == _i64x7hb7.PhotoKind) {
      return _i64x7hb7.PhotoKind.fromJson(data) as T;
    }
    if (t == _ihcep1yn.PhotoSurface) {
      return _ihcep1yn.PhotoSurface.fromJson(data) as T;
    }
    if (t == _icqhawml.PremisesType) {
      return _icqhawml.PremisesType.fromJson(data) as T;
    }
    if (t == _i8ctgxfn.Product) {
      return _i8ctgxfn.Product.fromJson(data) as T;
    }
    if (t == _ip498y4e.RepeatOffender) {
      return _ip498y4e.RepeatOffender.fromJson(data) as T;
    }
    if (t == _ikp19qr5.RuleDef) {
      return _ikp19qr5.RuleDef.fromJson(data) as T;
    }
    if (t == _i5196xe9.RuleSet) {
      return _i5196xe9.RuleSet.fromJson(data) as T;
    }
    if (t == _irppk4sx.StickerObs) {
      return _irppk4sx.StickerObs.fromJson(data) as T;
    }
    if (t == _ixrn3cz3.Store) {
      return _ixrn3cz3.Store.fromJson(data) as T;
    }
    if (t == _i5hrkain.TriState) {
      return _i5hrkain.TriState.fromJson(data) as T;
    }
    if (t == _in1yelte.UploadTicket) {
      return _in1yelte.UploadTicket.fromJson(data) as T;
    }
    if (t == _is.getType<_iwmnnp84.CommodityType?>()) {
      return (data != null ? _iwmnnp84.CommodityType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie3wog8x.CoverageStatus?>()) {
      return (data != null ? _ie3wog8x.CoverageStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iivhpjqb.FieldStatus?>()) {
      return (data != null ? _iivhpjqb.FieldStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie5lzlvp.Finding?>()) {
      return (data != null ? _ie5lzlvp.Finding.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if762ra7.ImportStatus?>()) {
      return (data != null ? _if762ra7.ImportStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuwlgp2x.Inspection?>()) {
      return (data != null ? _iuwlgp2x.Inspection.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8rxsq7o.InspectionContext?>()) {
      return (data != null ? _i8rxsq7o.InspectionContext.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ii6uqfwq.InspectionEvent?>()) {
      return (data != null ? _ii6uqfwq.InspectionEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8ypdqg6.InspectionPhoto?>()) {
      return (data != null ? _i8ypdqg6.InspectionPhoto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im8pcnbl.InspectionResult?>()) {
      return (data != null ? _im8pcnbl.InspectionResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io7c4zwf.InspectionStatus?>()) {
      return (data != null ? _io7c4zwf.InspectionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_inyfkzxy.LabelField?>()) {
      return (data != null ? _inyfkzxy.LabelField.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilp19mk0.NotAnOfficerException?>()) {
      return (data != null
              ? _ilp19mk0.NotAnOfficerException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8p143l9.Officer?>()) {
      return (data != null ? _i8p143l9.Officer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i45i35ri.OfficerRole?>()) {
      return (data != null ? _i45i35ri.OfficerRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i76t1xe4.Outcome?>()) {
      return (data != null ? _i76t1xe4.Outcome.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i64x7hb7.PhotoKind?>()) {
      return (data != null ? _i64x7hb7.PhotoKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihcep1yn.PhotoSurface?>()) {
      return (data != null ? _ihcep1yn.PhotoSurface.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icqhawml.PremisesType?>()) {
      return (data != null ? _icqhawml.PremisesType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8ctgxfn.Product?>()) {
      return (data != null ? _i8ctgxfn.Product.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ip498y4e.RepeatOffender?>()) {
      return (data != null ? _ip498y4e.RepeatOffender.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikp19qr5.RuleDef?>()) {
      return (data != null ? _ikp19qr5.RuleDef.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5196xe9.RuleSet?>()) {
      return (data != null ? _i5196xe9.RuleSet.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irppk4sx.StickerObs?>()) {
      return (data != null ? _irppk4sx.StickerObs.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixrn3cz3.Store?>()) {
      return (data != null ? _ixrn3cz3.Store.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5hrkain.TriState?>()) {
      return (data != null ? _i5hrkain.TriState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in1yelte.UploadTicket?>()) {
      return (data != null ? _in1yelte.UploadTicket.fromJson(data) : null) as T;
    }
    if (t == List<_inyfkzxy.LabelField>) {
      return (data as List)
              .map((e) => deserialize<_inyfkzxy.LabelField>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_inyfkzxy.LabelField>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_inyfkzxy.LabelField>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_irppk4sx.StickerObs>) {
      return (data as List)
              .map((e) => deserialize<_irppk4sx.StickerObs>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_irppk4sx.StickerObs>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_irppk4sx.StickerObs>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ie5lzlvp.Finding>) {
      return (data as List)
              .map((e) => deserialize<_ie5lzlvp.Finding>(e))
              .toList()
          as T;
    }
    if (t == List<_i8ypdqg6.InspectionPhoto>) {
      return (data as List)
              .map((e) => deserialize<_i8ypdqg6.InspectionPhoto>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i8ypdqg6.InspectionPhoto>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i8ypdqg6.InspectionPhoto>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ikp19qr5.RuleDef>) {
      return (data as List)
              .map((e) => deserialize<_ikp19qr5.RuleDef>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ikp19qr5.RuleDef>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ikp19qr5.RuleDef>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iyay81vb.Store>) {
      return (data as List).map((e) => deserialize<_iyay81vb.Store>(e)).toList()
          as T;
    }
    if (t == List<_ii8u9lef.RepeatOffender>) {
      return (data as List)
              .map((e) => deserialize<_ii8u9lef.RepeatOffender>(e))
              .toList()
          as T;
    }
    if (t == List<_idt.ByteData>) {
      return (data as List).map((e) => deserialize<_idt.ByteData>(e)).toList()
          as T;
    }
    if (t == List<_ig8fn843.PhotoSurface>) {
      return (data as List)
              .map((e) => deserialize<_ig8fn843.PhotoSurface>(e))
              .toList()
          as T;
    }
    if (t == List<_ixhi8dh4.PhotoKind>) {
      return (data as List)
              .map((e) => deserialize<_ixhi8dh4.PhotoKind>(e))
              .toList()
          as T;
    }
    if (t == List<_iatygudr.InspectionPhoto>) {
      return (data as List)
              .map((e) => deserialize<_iatygudr.InspectionPhoto>(e))
              .toList()
          as T;
    }
    if (t == List<_i1xjbdwd.LabelField>) {
      return (data as List)
              .map((e) => deserialize<_i1xjbdwd.LabelField>(e))
              .toList()
          as T;
    }
    if (t == List<_ii4szvxt.InspectionEvent>) {
      return (data as List)
              .map((e) => deserialize<_ii4szvxt.InspectionEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ic4d1ira.RuleSet>) {
      return (data as List)
              .map((e) => deserialize<_ic4d1ira.RuleSet>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == Map<String, bool>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<bool>(v)),
          )
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iwmnnp84.CommodityType => 'CommodityType',
      _ie3wog8x.CoverageStatus => 'CoverageStatus',
      _iivhpjqb.FieldStatus => 'FieldStatus',
      _ie5lzlvp.Finding => 'Finding',
      _if762ra7.ImportStatus => 'ImportStatus',
      _iuwlgp2x.Inspection => 'Inspection',
      _i8rxsq7o.InspectionContext => 'InspectionContext',
      _ii6uqfwq.InspectionEvent => 'InspectionEvent',
      _i8ypdqg6.InspectionPhoto => 'InspectionPhoto',
      _im8pcnbl.InspectionResult => 'InspectionResult',
      _io7c4zwf.InspectionStatus => 'InspectionStatus',
      _inyfkzxy.LabelField => 'LabelField',
      _ilp19mk0.NotAnOfficerException => 'NotAnOfficerException',
      _i8p143l9.Officer => 'Officer',
      _i45i35ri.OfficerRole => 'OfficerRole',
      _i76t1xe4.Outcome => 'Outcome',
      _i64x7hb7.PhotoKind => 'PhotoKind',
      _ihcep1yn.PhotoSurface => 'PhotoSurface',
      _icqhawml.PremisesType => 'PremisesType',
      _i8ctgxfn.Product => 'Product',
      _ip498y4e.RepeatOffender => 'RepeatOffender',
      _ikp19qr5.RuleDef => 'RuleDef',
      _i5196xe9.RuleSet => 'RuleSet',
      _irppk4sx.StickerObs => 'StickerObs',
      _ixrn3cz3.Store => 'Store',
      _i5hrkain.TriState => 'TriState',
      _in1yelte.UploadTicket => 'UploadTicket',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('nirikshak.', '');
    }

    switch (data) {
      case _iwmnnp84.CommodityType():
        return 'CommodityType';
      case _ie3wog8x.CoverageStatus():
        return 'CoverageStatus';
      case _iivhpjqb.FieldStatus():
        return 'FieldStatus';
      case _ie5lzlvp.Finding():
        return 'Finding';
      case _if762ra7.ImportStatus():
        return 'ImportStatus';
      case _iuwlgp2x.Inspection():
        return 'Inspection';
      case _i8rxsq7o.InspectionContext():
        return 'InspectionContext';
      case _ii6uqfwq.InspectionEvent():
        return 'InspectionEvent';
      case _i8ypdqg6.InspectionPhoto():
        return 'InspectionPhoto';
      case _im8pcnbl.InspectionResult():
        return 'InspectionResult';
      case _io7c4zwf.InspectionStatus():
        return 'InspectionStatus';
      case _inyfkzxy.LabelField():
        return 'LabelField';
      case _ilp19mk0.NotAnOfficerException():
        return 'NotAnOfficerException';
      case _i8p143l9.Officer():
        return 'Officer';
      case _i45i35ri.OfficerRole():
        return 'OfficerRole';
      case _i76t1xe4.Outcome():
        return 'Outcome';
      case _i64x7hb7.PhotoKind():
        return 'PhotoKind';
      case _ihcep1yn.PhotoSurface():
        return 'PhotoSurface';
      case _icqhawml.PremisesType():
        return 'PremisesType';
      case _i8ctgxfn.Product():
        return 'Product';
      case _ip498y4e.RepeatOffender():
        return 'RepeatOffender';
      case _ikp19qr5.RuleDef():
        return 'RuleDef';
      case _i5196xe9.RuleSet():
        return 'RuleSet';
      case _irppk4sx.StickerObs():
        return 'StickerObs';
      case _ixrn3cz3.Store():
        return 'Store';
      case _i5hrkain.TriState():
        return 'TriState';
      case _in1yelte.UploadTicket():
        return 'UploadTicket';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CommodityType') {
      return deserialize<_iwmnnp84.CommodityType>(data['data']);
    }
    if (dataClassName == 'CoverageStatus') {
      return deserialize<_ie3wog8x.CoverageStatus>(data['data']);
    }
    if (dataClassName == 'FieldStatus') {
      return deserialize<_iivhpjqb.FieldStatus>(data['data']);
    }
    if (dataClassName == 'Finding') {
      return deserialize<_ie5lzlvp.Finding>(data['data']);
    }
    if (dataClassName == 'ImportStatus') {
      return deserialize<_if762ra7.ImportStatus>(data['data']);
    }
    if (dataClassName == 'Inspection') {
      return deserialize<_iuwlgp2x.Inspection>(data['data']);
    }
    if (dataClassName == 'InspectionContext') {
      return deserialize<_i8rxsq7o.InspectionContext>(data['data']);
    }
    if (dataClassName == 'InspectionEvent') {
      return deserialize<_ii6uqfwq.InspectionEvent>(data['data']);
    }
    if (dataClassName == 'InspectionPhoto') {
      return deserialize<_i8ypdqg6.InspectionPhoto>(data['data']);
    }
    if (dataClassName == 'InspectionResult') {
      return deserialize<_im8pcnbl.InspectionResult>(data['data']);
    }
    if (dataClassName == 'InspectionStatus') {
      return deserialize<_io7c4zwf.InspectionStatus>(data['data']);
    }
    if (dataClassName == 'LabelField') {
      return deserialize<_inyfkzxy.LabelField>(data['data']);
    }
    if (dataClassName == 'NotAnOfficerException') {
      return deserialize<_ilp19mk0.NotAnOfficerException>(data['data']);
    }
    if (dataClassName == 'Officer') {
      return deserialize<_i8p143l9.Officer>(data['data']);
    }
    if (dataClassName == 'OfficerRole') {
      return deserialize<_i45i35ri.OfficerRole>(data['data']);
    }
    if (dataClassName == 'Outcome') {
      return deserialize<_i76t1xe4.Outcome>(data['data']);
    }
    if (dataClassName == 'PhotoKind') {
      return deserialize<_i64x7hb7.PhotoKind>(data['data']);
    }
    if (dataClassName == 'PhotoSurface') {
      return deserialize<_ihcep1yn.PhotoSurface>(data['data']);
    }
    if (dataClassName == 'PremisesType') {
      return deserialize<_icqhawml.PremisesType>(data['data']);
    }
    if (dataClassName == 'Product') {
      return deserialize<_i8ctgxfn.Product>(data['data']);
    }
    if (dataClassName == 'RepeatOffender') {
      return deserialize<_ip498y4e.RepeatOffender>(data['data']);
    }
    if (dataClassName == 'RuleDef') {
      return deserialize<_ikp19qr5.RuleDef>(data['data']);
    }
    if (dataClassName == 'RuleSet') {
      return deserialize<_i5196xe9.RuleSet>(data['data']);
    }
    if (dataClassName == 'StickerObs') {
      return deserialize<_irppk4sx.StickerObs>(data['data']);
    }
    if (dataClassName == 'Store') {
      return deserialize<_ixrn3cz3.Store>(data['data']);
    }
    if (dataClassName == 'TriState') {
      return deserialize<_i5hrkain.TriState>(data['data']);
    }
    if (dataClassName == 'UploadTicket') {
      return deserialize<_in1yelte.UploadTicket>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('nirikshak', this);
    _iacs.Protocol().registerHostProtocol('nirikshak', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ie5lzlvp.Finding:
        return _ie5lzlvp.Finding.t;
      case _iuwlgp2x.Inspection:
        return _iuwlgp2x.Inspection.t;
      case _i8ypdqg6.InspectionPhoto:
        return _i8ypdqg6.InspectionPhoto.t;
      case _i8p143l9.Officer:
        return _i8p143l9.Officer.t;
      case _i8ctgxfn.Product:
        return _i8ctgxfn.Product.t;
      case _ikp19qr5.RuleDef:
        return _ikp19qr5.RuleDef.t;
      case _i5196xe9.RuleSet:
        return _i5196xe9.RuleSet.t;
      case _ixrn3cz3.Store:
        return _ixrn3cz3.Store.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'nirikshak';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
