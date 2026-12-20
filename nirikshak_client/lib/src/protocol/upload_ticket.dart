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

abstract class UploadTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UploadTicket._({
    required this.inspectionId,
    required this.path,
    required this.uploadDescription,
  });

  factory UploadTicket({
    required int inspectionId,
    required String path,
    required String uploadDescription,
  }) = _UploadTicketImpl;

  factory UploadTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadTicket(
      inspectionId: jsonSerialization['inspectionId'] as int,
      path: jsonSerialization['path'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
    );
  }

  int inspectionId;

  String path;

  String uploadDescription;

  /// Returns a shallow copy of this [UploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UploadTicket copyWith({
    int? inspectionId,
    String? path,
    String? uploadDescription,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadTicket',
      'inspectionId': inspectionId,
      'path': path,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadTicket',
      'inspectionId': inspectionId,
      'path': path,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UploadTicketImpl extends UploadTicket {
  _UploadTicketImpl({
    required int inspectionId,
    required String path,
    required String uploadDescription,
  }) : super._(
         inspectionId: inspectionId,
         path: path,
         uploadDescription: uploadDescription,
       );

  /// Returns a shallow copy of this [UploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UploadTicket copyWith({
    int? inspectionId,
    String? path,
    String? uploadDescription,
  }) {
    return UploadTicket(
      inspectionId: inspectionId ?? this.inspectionId,
      path: path ?? this.path,
      uploadDescription: uploadDescription ?? this.uploadDescription,
    );
  }
}
