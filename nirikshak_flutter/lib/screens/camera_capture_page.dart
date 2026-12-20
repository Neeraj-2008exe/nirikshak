import 'dart:async';

import 'package:camera/camera.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/photo_labels.dart';
import '../app/theme.dart';
import '../data/photo_service.dart';
import '../widgets/flow_widgets.dart';

/// Result returned when the officer takes a shot inside [CameraCapturePage].
final class CameraShotResult {
  const CameraShotResult({
    required this.bytes,
    required this.surface,
    required this.kind,
  });

  final Uint8List bytes;
  final PhotoSurface surface;
  final PhotoKind kind;
}

/// Full-screen in-app camera with framing guide, flash toggle, tap-to-focus,
/// and a post-shot "Which surface?" picker. Handles permission denial clearly.
class CameraCapturePage extends StatefulWidget {
  const CameraCapturePage({
    super.key,
    required this.initialSurface,
    required this.initialKind,
    required this.onUseGalleryFallback,
    this.photoService,
  });

  final PhotoSurface initialSurface;
  final PhotoKind initialKind;
  final VoidCallback onUseGalleryFallback;
  final PhotoService? photoService;

  @override
  State<CameraCapturePage> createState() => _CameraCapturePageState();
}

class _CameraCapturePageState extends State<CameraCapturePage> {
  CameraController? _controller;
  FlashMode _flashMode = FlashMode.off;
  String? _error;
  bool _permissionDenied = false;
  bool _initializing = true;
  bool _capturing = false;
  Offset? _focusPoint;
  late final PhotoService _photoService;

  @override
  void initState() {
    super.initState();
    _photoService = widget.photoService ?? PhotoService();
    unawaited(_initCamera());
  }

  @override
  void dispose() {
    unawaited(_controller?.dispose());
    super.dispose();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (!mounted) return;
        setState(() {
          _error =
              'No camera was found on this device. You can upload from the gallery instead.';
          _initializing = false;
        });
        return;
      }
      final rear = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        rear,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      try {
        await controller.setFlashMode(_flashMode);
      } catch (_) {
        // Web/some cameras do not support flash mode control.
      }
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
        _initializing = false;
      });
    } on CameraException catch (e) {
      if (!mounted) return;
      final denied =
          e.code == 'CameraAccessDenied' ||
          e.code == 'CameraAccessDeniedWithoutPrompt' ||
          e.code == 'CameraAccessRestricted';
      setState(() {
        _permissionDenied = denied;
        _error = denied
            ? 'Camera permission is denied. Enable camera access in Settings, or upload a photo from the gallery.'
            : 'Could not open the camera (${e.code}). Try uploading from the gallery.';
        _initializing = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error =
            'Could not start the camera on this device. You can upload from the gallery.';
        _initializing = false;
      });
    }
  }

  Future<void> _toggleFlash() async {
    final controller = _controller;
    if (controller == null) return;
    final next = switch (_flashMode) {
      FlashMode.off => FlashMode.auto,
      FlashMode.auto => FlashMode.torch,
      FlashMode.torch => FlashMode.off,
      FlashMode.always => FlashMode.off,
    };
    try {
      await controller.setFlashMode(next);
      if (mounted) setState(() => _flashMode = next);
    } catch (_) {
      // Device does not support requested flash mode.
    }
  }

  Future<void> _onTapToFocus(
    TapDownDetails details,
    BoxConstraints constraints,
  ) async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;
    final dx = (details.localPosition.dx / constraints.maxWidth).clamp(
      0.0,
      1.0,
    );
    final dy = (details.localPosition.dy / constraints.maxHeight).clamp(
      0.0,
      1.0,
    );
    setState(() => _focusPoint = details.localPosition);
    try {
      await controller.setFocusPoint(Offset(dx, dy));
      await controller.setExposurePoint(Offset(dx, dy));
    } catch (_) {
      // Ignore unsupported focus/exposure control.
    }
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _focusPoint = null);
    });
  }

  Future<void> _capture() async {
    final controller = _controller;
    if (controller == null || _capturing) return;
    setState(() => _capturing = true);
    try {
      unawaited(HapticFeedback.lightImpact());
      final shot = await controller.takePicture();
      final raw = await shot.readAsBytes();
      final compressed = await _photoService.compressPhoto(raw);
      if (!mounted) return;
      final meta = await _askSurface(compressed);
      if (!mounted || meta == null) return;
      Navigator.of(context).pop(
        CameraShotResult(
          bytes: compressed,
          surface: meta.$1,
          kind: meta.$2,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not capture photo: $e')),
      );
    } finally {
      if (mounted) setState(() => _capturing = false);
    }
  }

  Future<(PhotoSurface, PhotoKind)?> _askSurface(Uint8List preview) {
    var selectedSurface = widget.initialSurface;
    var selectedKind = widget.initialKind;
    return showModalBottomSheet<(PhotoSurface, PhotoKind)>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Which surface?',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    child: SizedBox(
                      height: 140,
                      child: ColoredBox(
                        color: AppColors.photoBackdrop,
                        child: Image.memory(preview, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final s in PhotoSurface.values)
                        ChoiceChip(
                          label: Text(photoSurfaceLabel(s)),
                          selected: selectedSurface == s,
                          onSelected: (_) =>
                              setSheetState(() => selectedSurface = s),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<PhotoKind>(
                    segments: const [
                      ButtonSegment(
                        value: PhotoKind.wholePanel,
                        label: Text('Whole panel'),
                        icon: Icon(Icons.crop_free),
                      ),
                      ButtonSegment(
                        value: PhotoKind.closeUp,
                        label: Text('Close-up'),
                        icon: Icon(Icons.zoom_in),
                      ),
                    ],
                    selected: {selectedKind},
                    onSelectionChanged: (sel) =>
                        setSheetState(() => selectedKind = sel.first),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('Retake'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => Navigator.of(
                            sheetContext,
                          ).pop((selectedSurface, selectedKind)),
                          icon: const Icon(Icons.check),
                          label: const Text('Add photo'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  IconData get _flashIcon => switch (_flashMode) {
    FlashMode.off => Icons.flash_off,
    FlashMode.auto => Icons.flash_auto,
    FlashMode.torch => Icons.flash_on,
    FlashMode.always => Icons.flash_on,
  };

  /// Fallback when the live preview cannot open (e.g. camera busy in another
  /// tab/app): use the phone's own camera app via the system picker.
  Future<void> _takeWithPhoneCamera() async {
    try {
      final bytes = await _photoService.captureAndCompress();
      if (bytes == null || !mounted) return;
      final meta = await _askSurface(bytes);
      if (!mounted || meta == null) return;
      Navigator.of(context).pop(
        CameraShotResult(bytes: bytes, surface: meta.$1, kind: meta.$2),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not take the photo. Try the gallery.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return Scaffold(
      backgroundColor: AppColors.photoBackdrop,
      appBar: AppBar(
        backgroundColor: AppColors.photoBackdrop,
        foregroundColor: AppColors.surfaceCard,
        title: Text('Capture ${photoSurfaceLabel(widget.initialSurface)}'),
        actions: [
          if (controller != null)
            IconButton(
              onPressed: _toggleFlash,
              tooltip: 'Flash mode',
              icon: Icon(_flashIcon),
            ),
        ],
      ),
      body: _initializing
          ? const Center(child: CircularProgressIndicator())
          : _error != null || controller == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _permissionDenied
                          ? Icons.no_photography_outlined
                          : Icons.videocam_off_outlined,
                      size: 48,
                      color: AppColors.surfaceCard,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _error ?? 'Camera unavailable.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.surfaceCard,
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _takeWithPhoneCamera,
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: const Text('Take photo with phone camera'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onUseGalleryFallback();
                      },
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Upload from gallery'),
                    ),
                  ],
                ),
              ),
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) => GestureDetector(
                    onTapDown: (d) => _onTapToFocus(d, constraints),
                    child: Center(
                      child: Viewfinder(
                        child: CameraPreview(controller),
                      ),
                    ),
                  ),
                ),
                if (_focusPoint != null)
                  Positioned(
                    left: _focusPoint!.dx - 24,
                    top: _focusPoint!.dy - 24,
                    child: IgnorePointer(
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.brand500,
                            width: 2,
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 24,
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Tap to focus · Fit label inside frame',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: AppColors.surfaceCard),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            TextButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                widget.onUseGalleryFallback();
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.surfaceCard,
                              ),
                              icon: const Icon(Icons.photo_library_outlined),
                              label: const Text('Gallery'),
                            ),
                            GestureDetector(
                              onTap: _capturing ? null : _capture,
                              child: Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.surfaceCard,
                                    width: 4,
                                  ),
                                ),
                                padding: const EdgeInsets.all(5),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _capturing
                                        ? AppColors.brand500
                                        : AppColors.surfaceCard,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 84),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
