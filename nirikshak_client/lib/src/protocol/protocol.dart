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
import 'package:nirikshak_client/src/protocol/inspection_event.dart'
    as _if4szwkn;
import 'package:nirikshak_client/src/protocol/inspection_photo.dart'
    as _ix8eqc4s;
import 'package:nirikshak_client/src/protocol/label_field.dart' as _iuiy0lhj;
import 'package:nirikshak_client/src/protocol/photo_kind.dart' as _is7oqt1h;
import 'package:nirikshak_client/src/protocol/photo_surface.dart' as _i81vq5cy;
import 'package:nirikshak_client/src/protocol/repeat_offender.dart'
    as _ixcilw1h;
import 'package:nirikshak_client/src/protocol/rule_set.dart' as _ijtrgyx8;
import 'package:nirikshak_client/src/protocol/store.dart' as _ixpk71hi;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iwmnnp84.CommodityType>,
          _isc.getType<_ie3wog8x.CoverageStatus>,
          _isc.getType<_iivhpjqb.FieldStatus>,
          _isc.getType<_ie5lzlvp.Finding>,
          _isc.getType<_if762ra7.ImportStatus>,
          _isc.getType<_iuwlgp2x.Inspection>,
          _isc.getType<_i8rxsq7o.InspectionContext>,
          _isc.getType<_ii6uqfwq.InspectionEvent>,
          _isc.getType<_i8ypdqg6.InspectionPhoto>,
          _isc.getType<_im8pcnbl.InspectionResult>,
          _isc.getType<_io7c4zwf.InspectionStatus>,
          _isc.getType<_inyfkzxy.LabelField>,
          _isc.getType<_ilp19mk0.NotAnOfficerException>,
          _isc.getType<_i8p143l9.Officer>,
          _isc.getType<_i45i35ri.OfficerRole>,
          _isc.getType<_i76t1xe4.Outcome>,
          _isc.getType<_i64x7hb7.PhotoKind>,
          _isc.getType<_ihcep1yn.PhotoSurface>,
          _isc.getType<_icqhawml.PremisesType>,
          _isc.getType<_i8ctgxfn.Product>,
          _isc.getType<_ip498y4e.RepeatOffender>,
          _isc.getType<_ikp19qr5.RuleDef>,
          _isc.getType<_i5196xe9.RuleSet>,
          _isc.getType<_irppk4sx.StickerObs>,
          _isc.getType<_ixrn3cz3.Store>,
          _isc.getType<_i5hrkain.TriState>,
          _isc.getType<_in1yelte.UploadTicket>,
          _isc.getType<_iwmnnp84.CommodityType?>,
          _isc.getType<_ie3wog8x.CoverageStatus?>,
          _isc.getType<_iivhpjqb.FieldStatus?>,
          _isc.getType<_ie5lzlvp.Finding?>,
          _isc.getType<_if762ra7.ImportStatus?>,
          _isc.getType<_iuwlgp2x.Inspection?>,
          _isc.getType<_i8rxsq7o.InspectionContext?>,
          _isc.getType<_ii6uqfwq.InspectionEvent?>,
          _isc.getType<_i8ypdqg6.InspectionPhoto?>,
          _isc.getType<_im8pcnbl.InspectionResult?>,
          _isc.getType<_io7c4zwf.InspectionStatus?>,
          _isc.getType<_inyfkzxy.LabelField?>,
          _isc.getType<_ilp19mk0.NotAnOfficerException?>,
          _isc.getType<_i8p143l9.Officer?>,
          _isc.getType<_i45i35ri.OfficerRole?>,
          _isc.getType<_i76t1xe4.Outcome?>,
          _isc.getType<_i64x7hb7.PhotoKind?>,
          _isc.getType<_ihcep1yn.PhotoSurface?>,
          _isc.getType<_icqhawml.PremisesType?>,
          _isc.getType<_i8ctgxfn.Product?>,
          _isc.getType<_ip498y4e.RepeatOffender?>,
          _isc.getType<_ikp19qr5.RuleDef?>,
          _isc.getType<_i5196xe9.RuleSet?>,
          _isc.getType<_irppk4sx.StickerObs?>,
          _isc.getType<_ixrn3cz3.Store?>,
          _isc.getType<_i5hrkain.TriState?>,
          _isc.getType<_in1yelte.UploadTicket?>,
          _isc.getType<List<_inyfkzxy.LabelField>>,
          _isc.getType<List<_inyfkzxy.LabelField>?>,
          _isc.getType<List<_irppk4sx.StickerObs>>,
          _isc.getType<List<_irppk4sx.StickerObs>?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ie5lzlvp.Finding>>,
          _isc.getType<List<_i8ypdqg6.InspectionPhoto>>,
          _isc.getType<List<_i8ypdqg6.InspectionPhoto>?>,
          _isc.getType<List<_ikp19qr5.RuleDef>>,
          _isc.getType<List<_ikp19qr5.RuleDef>?>,
          _isc.getType<List<_ixpk71hi.Store>>,
          _isc.getType<List<_ixcilw1h.RepeatOffender>>,
          _isc.getType<List<_idt.ByteData>>,
          _isc.getType<List<_i81vq5cy.PhotoSurface>>,
          _isc.getType<List<_is7oqt1h.PhotoKind>>,
          _isc.getType<List<_ix8eqc4s.InspectionPhoto>>,
          _isc.getType<List<_iuiy0lhj.LabelField>>,
          _isc.getType<List<_if4szwkn.InspectionEvent>>,
          _isc.getType<List<_ijtrgyx8.RuleSet>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<Map<String, bool>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_iwmnnp84.CommodityType?>()) {
      return (data != null ? _iwmnnp84.CommodityType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie3wog8x.CoverageStatus?>()) {
      return (data != null ? _ie3wog8x.CoverageStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iivhpjqb.FieldStatus?>()) {
      return (data != null ? _iivhpjqb.FieldStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ie5lzlvp.Finding?>()) {
      return (data != null ? _ie5lzlvp.Finding.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if762ra7.ImportStatus?>()) {
      return (data != null ? _if762ra7.ImportStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuwlgp2x.Inspection?>()) {
      return (data != null ? _iuwlgp2x.Inspection.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8rxsq7o.InspectionContext?>()) {
      return (data != null ? _i8rxsq7o.InspectionContext.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii6uqfwq.InspectionEvent?>()) {
      return (data != null ? _ii6uqfwq.InspectionEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8ypdqg6.InspectionPhoto?>()) {
      return (data != null ? _i8ypdqg6.InspectionPhoto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im8pcnbl.InspectionResult?>()) {
      return (data != null ? _im8pcnbl.InspectionResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io7c4zwf.InspectionStatus?>()) {
      return (data != null ? _io7c4zwf.InspectionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inyfkzxy.LabelField?>()) {
      return (data != null ? _inyfkzxy.LabelField.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilp19mk0.NotAnOfficerException?>()) {
      return (data != null
              ? _ilp19mk0.NotAnOfficerException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8p143l9.Officer?>()) {
      return (data != null ? _i8p143l9.Officer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i45i35ri.OfficerRole?>()) {
      return (data != null ? _i45i35ri.OfficerRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i76t1xe4.Outcome?>()) {
      return (data != null ? _i76t1xe4.Outcome.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i64x7hb7.PhotoKind?>()) {
      return (data != null ? _i64x7hb7.PhotoKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihcep1yn.PhotoSurface?>()) {
      return (data != null ? _ihcep1yn.PhotoSurface.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icqhawml.PremisesType?>()) {
      return (data != null ? _icqhawml.PremisesType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8ctgxfn.Product?>()) {
      return (data != null ? _i8ctgxfn.Product.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip498y4e.RepeatOffender?>()) {
      return (data != null ? _ip498y4e.RepeatOffender.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikp19qr5.RuleDef?>()) {
      return (data != null ? _ikp19qr5.RuleDef.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5196xe9.RuleSet?>()) {
      return (data != null ? _i5196xe9.RuleSet.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irppk4sx.StickerObs?>()) {
      return (data != null ? _irppk4sx.StickerObs.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixrn3cz3.Store?>()) {
      return (data != null ? _ixrn3cz3.Store.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5hrkain.TriState?>()) {
      return (data != null ? _i5hrkain.TriState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in1yelte.UploadTicket?>()) {
      return (data != null ? _in1yelte.UploadTicket.fromJson(data) : null) as T;
    }
    if (t == List<_inyfkzxy.LabelField>) {
      return (data as List)
              .map((e) => deserialize<_inyfkzxy.LabelField>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_inyfkzxy.LabelField>?>()) {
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
    if (t == _isc.getType<List<_irppk4sx.StickerObs>?>()) {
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
    if (t == _isc.getType<List<_i8ypdqg6.InspectionPhoto>?>()) {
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
    if (t == _isc.getType<List<_ikp19qr5.RuleDef>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ikp19qr5.RuleDef>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ixpk71hi.Store>) {
      return (data as List).map((e) => deserialize<_ixpk71hi.Store>(e)).toList()
          as T;
    }
    if (t == List<_ixcilw1h.RepeatOffender>) {
      return (data as List)
              .map((e) => deserialize<_ixcilw1h.RepeatOffender>(e))
              .toList()
          as T;
    }
    if (t == List<_idt.ByteData>) {
      return (data as List).map((e) => deserialize<_idt.ByteData>(e)).toList()
          as T;
    }
    if (t == List<_i81vq5cy.PhotoSurface>) {
      return (data as List)
              .map((e) => deserialize<_i81vq5cy.PhotoSurface>(e))
              .toList()
          as T;
    }
    if (t == List<_is7oqt1h.PhotoKind>) {
      return (data as List)
              .map((e) => deserialize<_is7oqt1h.PhotoKind>(e))
              .toList()
          as T;
    }
    if (t == List<_ix8eqc4s.InspectionPhoto>) {
      return (data as List)
              .map((e) => deserialize<_ix8eqc4s.InspectionPhoto>(e))
              .toList()
          as T;
    }
    if (t == List<_iuiy0lhj.LabelField>) {
      return (data as List)
              .map((e) => deserialize<_iuiy0lhj.LabelField>(e))
              .toList()
          as T;
    }
    if (t == List<_if4szwkn.InspectionEvent>) {
      return (data as List)
              .map((e) => deserialize<_if4szwkn.InspectionEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ijtrgyx8.RuleSet>) {
      return (data as List)
              .map((e) => deserialize<_ijtrgyx8.RuleSet>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('nirikshak', this);
    _iacc.Protocol().registerHostProtocol('nirikshak', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
