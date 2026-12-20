import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';

import '../app/app_exceptions.dart';

/// Maximum allowed compressed photo size before upload (500 KB).
const int kMaxPhotoBytes = 500 * 1024;

/// Maximum longest side in pixels after compression.
const int kMaxPhotoLongestSide = 1600;

/// Handles camera capture and JPEG compression without runtime permissions.
///
/// Uses the system camera app via `ImageSource.camera`. Never logs image
/// contents, paths, or metadata.
class PhotoService {
  PhotoService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Opens the system camera and returns compressed JPEG bytes, or `null` if
  /// the officer cancels.
  Future<Uint8List?> captureAndCompress() async {
    final file = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 2000,
    );
    if (file == null) {
      return null;
    }
    final rawBytes = await file.readAsBytes();
    return compressPhoto(rawBytes);
  }

  /// Opens the photo gallery and returns compressed JPEG bytes, or `null` if
  /// the officer cancels.
  Future<Uint8List?> pickFromGalleryAndCompress() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 2000,
    );
    if (file == null) {
      return null;
    }
    final rawBytes = await file.readAsBytes();
    return compressPhoto(rawBytes);
  }

  /// Compresses [rawBytes] to a JPEG with longest side at most 1600 px:
  /// first at quality 80, then at quality 65 if over 500 KB.
  ///
  /// Throws [PhotoTooLargeException] if the result still exceeds 500 KB.
  Future<Uint8List> compressPhoto(Uint8List rawBytes) async {
    final (targetWidth, targetHeight) = await _targetDimensions(rawBytes);

    final firstPass = await FlutterImageCompress.compressWithList(
      rawBytes,
      minWidth: targetWidth,
      minHeight: targetHeight,
      quality: 80,
      autoCorrectionAngle: true,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
    if (firstPass.lengthInBytes <= kMaxPhotoBytes) {
      return firstPass;
    }

    // Recompress from raw bytes to avoid double-JPEG quality loss.
    final secondPass = await FlutterImageCompress.compressWithList(
      rawBytes,
      minWidth: targetWidth,
      minHeight: targetHeight,
      quality: 65,
      autoCorrectionAngle: true,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
    if (secondPass.lengthInBytes > kMaxPhotoBytes) {
      throw PhotoTooLargeException(secondPass.lengthInBytes, kMaxPhotoBytes);
    }
    return secondPass;
  }

  Future<(int, int)> _targetDimensions(Uint8List bytes) async {
    try {
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final width = frame.image.width;
      final height = frame.image.height;
      frame.image.dispose();
      codec.dispose();

      final longest = width > height ? width : height;
      if (longest <= kMaxPhotoLongestSide || longest == 0) {
        return (width, height);
      }
      final scale = kMaxPhotoLongestSide / longest;
      return (
        (width * scale).round().clamp(1, kMaxPhotoLongestSide),
        (height * scale).round().clamp(1, kMaxPhotoLongestSide),
      );
    } catch (_) {
      return (kMaxPhotoLongestSide, kMaxPhotoLongestSide);
    }
  }
}
