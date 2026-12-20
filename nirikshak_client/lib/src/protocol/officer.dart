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
import 'officer_role.dart' as _i45i35ri;

/// A Legal Metrology officer. The role is checked on the server.
/// Seeded by email; linked to the auth account on first sign-in.
abstract class Officer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Officer._({
    this.id,
    this.authUserId,
    required this.email,
    required this.name,
    required this.role,
    required this.district,
  });

  factory Officer({
    int? id,
    String? authUserId,
    required String email,
    required String name,
    required _i45i35ri.OfficerRole role,
    required String district,
  }) = _OfficerImpl;

  factory Officer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Officer(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String?,
      email: jsonSerialization['email'] as String,
      name: jsonSerialization['name'] as String,
      role: _i45i35ri.OfficerRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      district: jsonSerialization['district'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Auth user id (UUID string). Null until the officer first signs in.
  String? authUserId;

  String email;

  String name;

  _i45i35ri.OfficerRole role;

  String district;

  /// Returns a shallow copy of this [Officer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Officer copyWith({
    int? id,
    String? authUserId,
    String? email,
    String? name,
    _i45i35ri.OfficerRole? role,
    String? district,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Officer',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'email': email,
      'name': name,
      'role': role.toJson(),
      'district': district,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Officer',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'email': email,
      'name': name,
      'role': role.toJson(),
      'district': district,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfficerImpl extends Officer {
  _OfficerImpl({
    int? id,
    String? authUserId,
    required String email,
    required String name,
    required _i45i35ri.OfficerRole role,
    required String district,
  }) : super._(
         id: id,
         authUserId: authUserId,
         email: email,
         name: name,
         role: role,
         district: district,
       );

  /// Returns a shallow copy of this [Officer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Officer copyWith({
    Object? id = _Undefined,
    Object? authUserId = _Undefined,
    String? email,
    String? name,
    _i45i35ri.OfficerRole? role,
    String? district,
  }) {
    return Officer(
      id: id is int? ? id : this.id,
      authUserId: authUserId is String? ? authUserId : this.authUserId,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      district: district ?? this.district,
    );
  }
}
