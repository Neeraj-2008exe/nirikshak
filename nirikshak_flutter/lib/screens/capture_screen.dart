import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/motion.dart';
import '../app/photo_labels.dart';
import '../app/theme.dart';
import '../data/inspection_flow_state.dart';
import '../data/photo_service.dart';
import '../widgets/flow_widgets.dart';
import '../widgets/image_issue_banner.dart';
import '../widgets/measured_qty_field.dart';
import '../widgets/risk_badge.dart';
import 'camera_capture_page.dart';

/// Step 2 of 5: Surface checklist grid, in-app camera (primary), gallery upload
/// (secondary), Whole panel / Close-up toggle, and "Analyze N photos".
class CaptureScreen extends StatefulWidget {
  const CaptureScreen({
    super.key,
    required this.store,
    required this.photos,
    required this.measuredNetQty,
    required this.onPhotoAdded,
    required this.onPhotoRemoved,
    required this.onMeasuredQtyChanged,
    required this.onAnalyze,
    this.isCaptureMore = false,
    this.photoService,
    this.onBackToContext,
  });

  final Store store;
  final List<CapturedPhoto> photos;
  final double? measuredNetQty;
  final void Function(Uint8List bytes, PhotoSurface surface, PhotoKind kind)
  onPhotoAdded;
  final ValueChanged<int> onPhotoRemoved;
  final ValueChanged<double?> onMeasuredQtyChanged;
  final VoidCallback onAnalyze;
  final bool isCaptureMore;
  final PhotoService? photoService;
  final VoidCallback? onBackToContext;

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  late final PhotoService _photoService;
  late final TextEditingController _qtyController;
  PhotoKind _selectedKind = PhotoKind.wholePanel;
  PhotoSurface _selectedSurface = PhotoSurface.front;
  String? _qtyError;
  String? _captureError;
  bool _isBusy = false;

  @override
  void initState() {
    super.initState();
    _photoService = widget.photoService ?? PhotoService();
    _qtyController = TextEditingController(
      text: widget.measuredNetQty?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  Future<void> _openCamera([PhotoSurface? surface]) async {
    if (widget.photos.length >= kMaxPhotosPerInspection) {
      setState(() {
        _captureError =
            'Maximum $kMaxPhotosPerInspection photos per inspection.';
      });
      return;
    }
    final targetSurface = surface ?? _selectedSurface;
    setState(() {
      _selectedSurface = targetSurface;
      _captureError = null;
    });
    final shot = await Navigator.of(context).push<CameraShotResult>(
      MaterialPageRoute<CameraShotResult>(
        builder: (_) => CameraCapturePage(
          initialSurface: targetSurface,
          initialKind: _selectedKind,
          photoService: _photoService,
          onUseGalleryFallback: () => _pickFromGallery(targetSurface),
        ),
      ),
    );
    if (!mounted || shot == null) return;
    widget.onPhotoAdded(shot.bytes, shot.surface, shot.kind);
  }

  Future<void> _pickFromGallery([PhotoSurface? surface]) async {
    if (widget.photos.length >= kMaxPhotosPerInspection) {
      setState(() {
        _captureError =
            'Maximum $kMaxPhotosPerInspection photos per inspection.';
      });
      return;
    }
    final targetSurface = surface ?? _selectedSurface;
    setState(() {
      _captureError = null;
      _isBusy = true;
    });
    try {
      final compressed = await _photoService.pickFromGalleryAndCompress();
      if (!mounted || compressed == null) return;
      widget.onPhotoAdded(compressed, targetSurface, _selectedKind);
    } catch (error) {
      if (!mounted) return;
      setState(() => _captureError = '$error');
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _onQtyChanged(String raw) {
    final (value, error) = MeasuredQtyField.parseAndValidate(raw);
    setState(() => _qtyError = error);
    if (error == null) widget.onMeasuredQtyChanged(value);
  }

  void _submit() {
    final (value, error) = MeasuredQtyField.parseAndValidate(
      _qtyController.text,
    );
    if (error != null) {
      setState(() => _qtyError = error);
      return;
    }
    widget.onMeasuredQtyChanged(value);
    widget.onAnalyze();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final count = widget.photos.length;
    final pendingCount = widget.photos.where((p) => !p.uploaded).length;
    final canAddMore = count < kMaxPhotosPerInspection && !_isBusy;
    final analyzeCount = widget.isCaptureMore ? pendingCount : count;
    final analyzeLabel = analyzeCount == 1
        ? 'Analyze 1 photo'
        : 'Analyze $analyzeCount photos';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const StepProgress(current: 1),
          const SizedBox(height: 16),
          Reveal(child: _StoreHeader(store: widget.store)),
          if (widget.isCaptureMore) ...[
            const SizedBox(height: 12),
            const ImageIssueBanner(
              message:
                  'Adding more photos to this inspection. Existing verified fields are kept.',
              icon: Icons.add_a_photo_outlined,
            ),
          ],
          if (_captureError != null) ...[
            const SizedBox(height: 12),
            ImageIssueBanner(
              message: _captureError!,
              icon: Icons.error_outline,
            ),
          ],
          const SizedBox(height: 16),
          SectionCard(
            icon: Icons.grid_view_rounded,
            title: 'Surface checklist',
            subtitle: 'Tap a surface to photograph it.',
            pill: count == 1 ? '1 photo' : '$count photos',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                  selected: {_selectedKind},
                  onSelectionChanged: (s) =>
                      setState(() => _selectedKind = s.first),
                ),
                const SizedBox(height: 14),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.92,
                  ),
                  itemCount: PhotoSurface.values.length,
                  itemBuilder: (context, index) {
                    final surface = PhotoSurface.values[index];
                    final match = widget.photos
                        .where((p) => p.surface == surface)
                        .lastOrNull;
                    final selected = _selectedSurface == surface;
                    return _SurfaceTile(
                      surface: surface,
                      photo: match,
                      selected: selected,
                      onTap: canAddMore ? () => _openCamera(surface) : null,
                    );
                  },
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: canAddMore ? () => _openCamera() : null,
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: Text(
                    _isBusy
                        ? 'Preparing photo…'
                        : 'Open camera (${photoSurfaceLabel(_selectedSurface)})',
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: canAddMore ? () => _pickFromGallery() : null,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Upload from gallery'),
                ),
              ],
            ),
          ),
          if (widget.photos.isNotEmpty) ...[
            const SizedBox(height: 14),
            SectionCard(
              icon: Icons.collections_outlined,
              title: 'Captured photos',
              pill: '$count / $kMaxPhotosPerInspection',
              child: SizedBox(
                height: 92,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.photos.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final p = widget.photos[i];
                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.card),
                          child: SizedBox(
                            width: 84,
                            height: 92,
                            child: Image.memory(p.bytes, fit: BoxFit.cover),
                          ),
                        ),
                        Positioned(
                          left: 4,
                          bottom: 4,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.ink.withValues(alpha: 0.78),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              photoSurfaceLabel(p.surface),
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.surfaceCard,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                        if (!p.uploaded || !widget.isCaptureMore)
                          Positioned(
                            right: 2,
                            top: 2,
                            child: InkWell(
                              onTap: () => widget.onPhotoRemoved(i),
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: AppColors.surfaceCard,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 14,
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          SectionCard(
            icon: Icons.scale_outlined,
            title: 'Net quantity check',
            subtitle: 'Weigh the pack and remove the tare.',
            pill: 'Optional',
            child: MeasuredQtyField(
              controller: _qtyController,
              errorText: _qtyError,
              enabled: !_isBusy,
              onChanged: _onQtyChanged,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: analyzeCount > 0 && !_isBusy ? _submit : null,
            icon: const Icon(Icons.auto_awesome_outlined),
            label: Text(analyzeLabel),
          ),
          if (widget.onBackToContext != null && !widget.isCaptureMore) ...[
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: widget.onBackToContext,
              icon: const Icon(Icons.arrow_back, size: 16),
              label: const Text('Edit context'),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            'The AI only reads the label. You confirm. The rules decide.',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SurfaceTile extends StatelessWidget {
  const _SurfaceTile({
    required this.surface,
    required this.photo,
    required this.selected,
    required this.onTap,
  });

  final PhotoSurface surface;
  final CapturedPhoto? photo;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasPhoto = photo != null;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: hasPhoto
          ? AppColors.verifiedBg
          : (selected ? AppColors.brand50 : AppColors.surfaceMuted),
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: hasPhoto
                  ? AppColors.verifiedFg
                  : (selected ? AppColors.brand500 : AppColors.border),
              width: selected || hasPhoto ? 1.5 : 1,
            ),
          ),
          padding: const EdgeInsets.all(6),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (hasPhoto)
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(photo!.bytes, fit: BoxFit.cover),
                      ),
                    )
                  else
                    Expanded(
                      child: Icon(
                        photoSurfaceIcon(surface),
                        size: 24,
                        color: selected
                            ? AppColors.brand700
                            : AppColors.textSecondary,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    photoSurfaceLabel(surface),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
              if (hasPhoto)
                const Positioned(
                  right: 2,
                  top: 2,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: AppColors.verifiedFg,
                    child: Icon(
                      Icons.check,
                      size: 12,
                      color: AppColors.surfaceCard,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoreHeader extends StatelessWidget {
  const _StoreHeader({required this.store});

  final Store store;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.modal),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconBadge(icon: Icons.storefront_outlined, size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.name,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  store.address,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                RiskBadge(
                  riskScore: store.riskScore,
                  inspectionCount: store.inspectionCount,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
