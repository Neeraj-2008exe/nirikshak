import 'package:nirikshak_client/nirikshak_client.dart';

/// Thrown when an authenticated account is not registered as an officer.
///
/// Mirrors the server's upcoming `NotAnOfficerException`.
class NotRegisteredOfficerException implements Exception {
  const NotRegisteredOfficerException([
    this.message = 'This account is not registered as an officer.',
  ]);

  final String message;

  @override
  String toString() => message;
}

/// Thrown when uploading a pack photo to cloud storage fails.
class PhotoUploadException implements Exception {
  const PhotoUploadException([
    this.message = 'Could not upload the photo. Please try again.',
  ]);

  final String message;

  @override
  String toString() => message;
}

/// Thrown when a compressed pack photo still exceeds the upload size limit.
class PhotoTooLargeException implements Exception {
  const PhotoTooLargeException(this.sizeBytes, this.maxBytes);

  final int sizeBytes;
  final int maxBytes;

  @override
  String toString() {
    final sizeKb = (sizeBytes / 1024).round();
    final maxKb = (maxBytes / 1024).round();
    return 'Photo is still too large ($sizeKb KB). Maximum allowed is $maxKb KB. '
        'Please retake in better lighting or frame the label closer.';
  }
}

/// Returns true if [error] represents an unregistered officer account.
///
/// Matches both [NotRegisteredOfficerException] and the generated server
/// `NotAnOfficerException` once added to `nirikshak_client`.
bool isNotAnOfficerError(Object error) {
  if (error is NotRegisteredOfficerException) {
    return true;
  }
  return error is NotAnOfficerException;
}
