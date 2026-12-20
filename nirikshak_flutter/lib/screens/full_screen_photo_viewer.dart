import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../app/theme.dart';

/// Full-screen pinch-zoom viewer for a captured pack photograph.
class FullScreenPhotoViewer extends StatelessWidget {
  const FullScreenPhotoViewer({super.key, required this.photoBytes});

  final Uint8List photoBytes;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppColors.photoBackdrop,
      appBar: AppBar(
        backgroundColor: AppColors.photoBackdrop,
        foregroundColor: colors.onPrimary,
        title: const Text('Pack photo'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Close photo',
          icon: const Icon(Icons.close, semanticLabel: 'Close photo'),
        ),
      ),
      body: Center(
        child: InteractiveViewer(
          minScale: 1.0,
          maxScale: 5.0,
          child: Image.memory(
            photoBytes,
            fit: BoxFit.contain,
            semanticLabel: 'Zoomable photograph of the packaged product',
          ),
        ),
      ),
    );
  }
}
