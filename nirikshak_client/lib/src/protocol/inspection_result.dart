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
import 'finding.dart' as _ie5lzlvp;
import 'inspection.dart' as _iuwlgp2x;
import 'inspection_photo.dart' as _i8ypdqg6;
import 'store.dart' as _ixrn3cz3;

abstract class InspectionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InspectionResult._({
    required this.inspection,
    required this.store,
    required this.findings,
    this.photos,
  });

  factory InspectionResult({
    required _iuwlgp2x.Inspection inspection,
    required _ixrn3cz3.Store store,
    required List<_ie5lzlvp.Finding> findings,
    List<_i8ypdqg6.InspectionPhoto>? photos,
  }) = _InspectionResultImpl;

  factory InspectionResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectionResult(
      inspection: _i951cdua.Protocol().deserialize<_iuwlgp2x.Inspection>(
        jsonSerialization['inspection'],
      ),
      store: _i951cdua.Protocol().deserialize<_ixrn3cz3.Store>(
        jsonSerialization['store'],
      ),
      findings: _i951cdua.Protocol().deserialize<List<_ie5lzlvp.Finding>>(
        jsonSerialization['findings'],
      ),
      photos: jsonSerialization['photos'] == null
          ? null
          : _i951cdua.Protocol().deserialize<List<_i8ypdqg6.InspectionPhoto>>(
              jsonSerialization['photos'],
            ),
    );
  }

  _iuwlgp2x.Inspection inspection;

  _ixrn3cz3.Store store;

  List<_ie5lzlvp.Finding> findings;

  List<_i8ypdqg6.InspectionPhoto>? photos;

  /// Returns a shallow copy of this [InspectionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InspectionResult copyWith({
    _iuwlgp2x.Inspection? inspection,
    _ixrn3cz3.Store? store,
    List<_ie5lzlvp.Finding>? findings,
    List<_i8ypdqg6.InspectionPhoto>? photos =
        const _isc.$UndefinedList<_i8ypdqg6.InspectionPhoto>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectionResult',
      'inspection': inspection.toJson(),
      'store': store.toJson(),
      'findings': findings.toJson(valueToJson: (v) => v.toJson()),
      if (photos != null)
        'photos': photos?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectionResult',
      'inspection': inspection.toJsonForProtocol(),
      'store': store.toJsonForProtocol(),
      'findings': findings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (photos != null)
        'photos': photos?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _InspectionResultImpl extends InspectionResult {
  _InspectionResultImpl({
    required _iuwlgp2x.Inspection inspection,
    required _ixrn3cz3.Store store,
    required List<_ie5lzlvp.Finding> findings,
    List<_i8ypdqg6.InspectionPhoto>? photos,
  }) : super._(
         inspection: inspection,
         store: store,
         findings: findings,
         photos: photos,
       );

  /// Returns a shallow copy of this [InspectionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InspectionResult copyWith({
    _iuwlgp2x.Inspection? inspection,
    _ixrn3cz3.Store? store,
    List<_ie5lzlvp.Finding>? findings,
    List<_i8ypdqg6.InspectionPhoto>? photos =
        const _isc.$UndefinedList<_i8ypdqg6.InspectionPhoto>(),
  }) {
    return InspectionResult(
      inspection: inspection ?? this.inspection.copyWith(),
      store: store ?? this.store.copyWith(),
      findings: findings ?? this.findings.map((e0) => e0.copyWith()).toList(),
      photos: photos is _isc.UndefinedSentinel
          ? this.photos?.map((e0) => e0.copyWith()).toList()
          : photos,
    );
  }
}
