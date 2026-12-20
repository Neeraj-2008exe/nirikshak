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

/// Thrown when a signed-in account is not a registered officer, or lacks the role.
abstract class NotAnOfficerException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  NotAnOfficerException._({required this.message});

  factory NotAnOfficerException({required String message}) =
      _NotAnOfficerExceptionImpl;

  factory NotAnOfficerException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotAnOfficerException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [NotAnOfficerException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotAnOfficerException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotAnOfficerException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotAnOfficerException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'NotAnOfficerException(message: $message)';
  }
}

class _NotAnOfficerExceptionImpl extends NotAnOfficerException {
  _NotAnOfficerExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [NotAnOfficerException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotAnOfficerException copyWith({String? message}) {
    return NotAnOfficerException(message: message ?? this.message);
  }
}
