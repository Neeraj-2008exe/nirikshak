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
import 'photo_kind.dart' as _i64x7hb7;
import 'photo_surface.dart' as _ihcep1yn;

/// One photograph attached to an inspection.
abstract class InspectionPhoto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InspectionPhoto._({
    this.id,
    required this.inspectionId,
    required this.surface,
    required this.kind,
    required this.imagePath,
    this.imageUrl,
    required this.photoIndex,
    required this.createdAt,
  });

  factory InspectionPhoto({
    int? id,
    required int inspectionId,
    required _ihcep1yn.PhotoSurface surface,
    required _i64x7hb7.PhotoKind kind,
    required String imagePath,
    String? imageUrl,
    required int photoIndex,
    required DateTime createdAt,
  }) = _InspectionPhotoImpl;

  factory InspectionPhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectionPhoto(
      id: jsonSerialization['id'] as int?,
      inspectionId: jsonSerialization['inspectionId'] as int,
      surface: _ihcep1yn.PhotoSurface.fromJson(
        (jsonSerialization['surface'] as String),
      ),
      kind: _i64x7hb7.PhotoKind.fromJson((jsonSerialization['kind'] as String)),
      imagePath: jsonSerialization['imagePath'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      photoIndex: jsonSerialization['photoIndex'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int inspectionId;

  _ihcep1yn.PhotoSurface surface;

  _i64x7hb7.PhotoKind kind;

  String imagePath;

  String? imageUrl;

  int photoIndex;

  DateTime createdAt;

  /// Returns a shallow copy of this [InspectionPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InspectionPhoto copyWith({
    int? id,
    int? inspectionId,
    _ihcep1yn.PhotoSurface? surface,
    _i64x7hb7.PhotoKind? kind,
    String? imagePath,
    String? imageUrl,
    int? photoIndex,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectionPhoto',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'surface': surface.toJson(),
      'kind': kind.toJson(),
      'imagePath': imagePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'photoIndex': photoIndex,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectionPhoto',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      'surface': surface.toJson(),
      'kind': kind.toJson(),
      'imagePath': imagePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'photoIndex': photoIndex,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InspectionPhotoImpl extends InspectionPhoto {
  _InspectionPhotoImpl({
    int? id,
    required int inspectionId,
    required _ihcep1yn.PhotoSurface surface,
    required _i64x7hb7.PhotoKind kind,
    required String imagePath,
    String? imageUrl,
    required int photoIndex,
    required DateTime createdAt,
  }) : super._(
         id: id,
         inspectionId: inspectionId,
         surface: surface,
         kind: kind,
         imagePath: imagePath,
         imageUrl: imageUrl,
         photoIndex: photoIndex,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InspectionPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InspectionPhoto copyWith({
    Object? id = _Undefined,
    int? inspectionId,
    _ihcep1yn.PhotoSurface? surface,
    _i64x7hb7.PhotoKind? kind,
    String? imagePath,
    Object? imageUrl = _Undefined,
    int? photoIndex,
    DateTime? createdAt,
  }) {
    return InspectionPhoto(
      id: id is int? ? id : this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      surface: surface ?? this.surface,
      kind: kind ?? this.kind,
      imagePath: imagePath ?? this.imagePath,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      photoIndex: photoIndex ?? this.photoIndex,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
