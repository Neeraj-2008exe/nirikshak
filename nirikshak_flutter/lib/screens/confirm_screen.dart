import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/confidence_band.dart';
import '../app/motion.dart';
import '../app/photo_labels.dart';
import '../app/theme.dart';
import '../data/inspection_flow_state.dart';
import '../widgets/flow_widgets.dart';
import '../widgets/image_issue_banner.dart';
import '../widgets/label_field_edit_sheet.dart';
import '../widgets/label_field_row.dart';
import '../widgets/measured_qty_field.dart';
import '../widgets/sticker_warning_card.dart';
import 'full_screen_photo_viewer.dart';

/// Officer review screen showing the photo, warnings, and 15 ordered fields.
class ConfirmScreen extends StatefulWidget {
  const ConfirmScreen({
    super.key,
    required this.inspection,
    required this.fields,
    required this.stickers,
    required this.photoBytes,
    this.photos = const [],
    required this.extractionFailed,
    required this.measuredNetQty,
    required this.onFieldUpdated,
    required this.onMeasuredQtyChanged,
    required this.onConfirmAndCheck,
  });

  final Inspection inspection;
  final List<LabelField> fields;
  final List<StickerObs> stickers;
  final Uint8List photoBytes;
  final List<CapturedPhoto> photos;
  final bool extractionFailed;
  final double? measuredNetQty;
  final ValueChanged<LabelField> onFieldUpdated;
  final ValueChanged<double?> onMeasuredQtyChanged;
  final VoidCallback onConfirmAndCheck;

  @override
  State<ConfirmScreen> createState() => _ConfirmScreenState();
}

class _ConfirmScreenState extends State<ConfirmScreen> {
  late final TextEditingController _qtyController;
  String? _qtyError;

  @override
  void initState() {
    super.initState();
    _qtyController = TextEditingController(
      text: widget.measuredNetQty?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  void _openPhotoViewer(Uint8List bytes) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FullScreenPhotoViewer(photoBytes: bytes),
      ),
    );
  }

  void _editField(LabelField field) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => LabelFieldEditSheet(
        field: field,
        onSave: widget.onFieldUpdated,
      ),
    );
  }

  void _onQtyChanged(String raw) {
    final (value, error) = MeasuredQtyField.parseAndValidate(raw);
    setState(() {
      _qtyError = error;
    });
    if (error == null) {
      widget.onMeasuredQtyChanged(value);
    }
  }

  void _submit() {
    final (value, error) = MeasuredQtyField.parseAndValidate(
      _qtyController.text,
    );
    if (error != null) {
      setState(() {
        _qtyError = error;
      });
      return;
    }
    widget.onMeasuredQtyChanged(value);
    widget.onConfirmAndCheck();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final imageUsable = widget.inspection.imageUsable ?? true;
    final imageIssue = widget.inspection.imageIssue?.trim();
    final bands = [
      for (final f in widget.fields)
        confidenceBandFor(f, imageUsable: imageUsable),
    ];
    int count(ConfidenceBand b) => bands.where((x) => x == b).length;
    final verified = widget.fields.where((f) => f.officerVerified).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              const StepProgress(current: 2),
              const SizedBox(height: 16),
              Reveal(
                child: _PhotoHeader(
                  fallbackBytes: widget.photoBytes,
                  photos: widget.photos,
                  onTap: _openPhotoViewer,
                ),
              ),
              if (widget.extractionFailed) ...[
                const SizedBox(height: 12),
                const ImageIssueBanner(
                  message:
                      'Could not read the label. Enter the details by hand.',
                  icon: Icons.edit_note,
                ),
              ],
              if (!imageUsable) ...[
                const SizedBox(height: 12),
                ImageIssueBanner(
                  message: imageIssue != null && imageIssue.isNotEmpty
                      ? 'Image quality issue: $imageIssue'
                      : 'Image quality issue detected. Verify every field carefully.',
                ),
              ],
              if (widget.stickers.isNotEmpty) ...[
                const SizedBox(height: 12),
                for (final sticker in widget.stickers) ...[
                  _Attention(child: StickerWarningCard(sticker: sticker)),
                  const SizedBox(height: 8),
                ],
              ],
              const SizedBox(height: 16),
              Reveal(
                index: 1,
                child: _BandSummary(
                  reliable: count(ConfidenceBand.reliable),
                  tentative: count(ConfidenceBand.tentative),
                  unreadable: count(ConfidenceBand.unreadable),
                  verified: verified,
                  total: widget.fields.length,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Confirm label declarations',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Tap any row to edit or verify. The AI only reads; you confirm.',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              for (final (i, field) in widget.fields.indexed) ...[
                Reveal(
                  index: i + 2,
                  child: LabelFieldRow(
                    field: field,
                    imageUsable: imageUsable,
                    onTap: () => _editField(field),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              const SizedBox(height: 8),
              SectionCard(
                icon: Icons.scale_outlined,
                title: 'Net quantity check',
                subtitle: 'Weigh the pack and remove the tare.',
                pill: 'Optional',
                child: MeasuredQtyField(
                  controller: _qtyController,
                  errorText: _qtyError,
                  onChanged: _onQtyChanged,
                ),
              ),
            ],
          ),
        ),
        _ConfirmBar(
          verified: verified,
          total: widget.fields.length,
          onPressed: _submit,
        ),
      ],
    );
  }
}

class _PhotoHeader extends StatefulWidget {
  const _PhotoHeader({
    required this.fallbackBytes,
    required this.photos,
    required this.onTap,
  });

  final Uint8List fallbackBytes;
  final List<CapturedPhoto> photos;
  final ValueChanged<Uint8List> onTap;

  @override
  State<_PhotoHeader> createState() => _PhotoHeaderState();
}

class _PhotoHeaderState extends State<_PhotoHeader> {
  final PageController _pageController = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.photos.isNotEmpty
        ? widget.photos
        : [
            CapturedPhoto(
              bytes: widget.fallbackBytes,
              surface: PhotoSurface.front,
              kind: PhotoKind.wholePanel,
            ),
          ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 220,
          decoration: BoxDecoration(
            color: AppColors.photoBackdrop,
            borderRadius: BorderRadius.circular(AppRadius.panel),
            boxShadow: AppShadows.card,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: items.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return GestureDetector(
                    onTap: () => widget.onTap(item.bytes),
                    child: Image.memory(
                      item.bytes,
                      fit: BoxFit.contain,
                      semanticLabel:
                          'Captured ${photoSurfaceLabel(item.surface)} photo',
                    ),
                  );
                },
              ),
              const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.55, 1],
                      colors: [Color(0x00130F0C), Color(0x99130F0C)],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                top: 12,
                child: SoftPill(
                  text:
                      '${photoSurfaceLabel(items[_page].surface)} · ${photoKindLabel(items[_page].kind)}',
                  color: AppColors.ink,
                  background: const Color(0xE6FFFFFF),
                ),
              ),
              Positioned(
                right: 12,
                bottom: 12,
                child: SoftPill(
                  text: items.length > 1
                      ? '${_page + 1}/${items.length} · Tap to zoom'
                      : 'Tap to zoom',
                  icon: Icons.zoom_in,
                  color: AppColors.ink,
                  background: const Color(0xE6FFFFFF),
                ),
              ),
            ],
          ),
        ),
        if (items.length > 1) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < items.length; i++)
                Container(
                  width: i == _page ? 18 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _page ? AppColors.brand500 : AppColors.n200,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// How sure the reading is, at a glance: a segmented bar plus three counts.
class _BandSummary extends StatelessWidget {
  const _BandSummary({
    required this.reliable,
    required this.tentative,
    required this.unreadable,
    required this.verified,
    required this.total,
  });

  final int reliable;
  final int tentative;
  final int unreadable;
  final int verified;
  final int total;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final segments = [
      (reliable, AppColors.bandReliable),
      (tentative, AppColors.bandTentative),
      (unreadable, AppColors.bandUnreadable),
    ];

    Widget stat(int n, BandStyle style) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CountUp(
            value: n.toDouble(),
            decimals: 0,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: style.color,
            ),
          ),
          Text(
            style.label,
            style: textTheme.labelMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppRadius.modal),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const IconBadge(icon: Icons.auto_awesome_outlined, size: 36),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'What the AI read',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
              SoftPill(text: '$total fields'),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: SizedBox(
              height: 8,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (n, color) in segments)
                    if (n > 0)
                      Expanded(
                        flex: n,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: AppMotion.reduced(context) ? 1 : 0,
                            end: 1,
                          ),
                          duration: const Duration(milliseconds: 800),
                          curve: AppMotion.ease,
                          builder: (context, v, _) => Align(
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: v,
                              heightFactor: 1,
                              child: ColoredBox(color: color),
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              stat(reliable, BandStyle.of(ConfidenceBand.reliable)),
              stat(tentative, BandStyle.of(ConfidenceBand.tentative)),
              stat(unreadable, BandStyle.of(ConfidenceBand.unreadable)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Draws the eye to a warning: slides in, then nudges sideways once.
class _Attention extends StatelessWidget {
  const _Attention({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) return child;
    return child
        .animate()
        .fadeIn(duration: AppMotion.reveal, curve: AppMotion.ease)
        .moveY(
          begin: 8,
          end: 0,
          duration: AppMotion.reveal,
          curve: AppMotion.ease,
        )
        .then(delay: const Duration(milliseconds: 150))
        .shakeX(hz: 4, amount: 3, duration: const Duration(milliseconds: 450));
  }
}

/// Pinned bottom bar with the verified count and the main action.
class _ConfirmBar extends StatelessWidget {
  const _ConfirmBar({
    required this.verified,
    required this.total,
    required this.onPressed,
  });

  final int verified;
  final int total;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceCard,
        border: Border(top: BorderSide(color: AppColors.border)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0F130F0C),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedSwitcher(
                      duration: AppMotion.popover,
                      transitionBuilder: (c, a) =>
                          ScaleTransition(scale: a, child: c),
                      child: Text(
                        '$verified / $total',
                        key: ValueKey(verified),
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    Text(
                      'checked by you',
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: onPressed,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                  ),
                  icon: const Icon(Icons.gavel_outlined, size: 18),
                  label: const Text(
                    'Confirm and check',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
