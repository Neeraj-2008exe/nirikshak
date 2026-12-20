// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../app/motion.dart';
import '../app/theme.dart';

/// Five-step progress for an inspection: Context, Capture, Confirm, Result, Report.
/// Shows a clear "STEP x OF 5" header above the animated bar.
class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.current});

  /// 0 = Context, 1 = Capture, 2 = Confirm, 3 = Result, 4 = Report.
  final int current;

  static const _labels = [
    'Context',
    'Capture',
    'Confirm',
    'Result',
    'Report',
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final reduced = AppMotion.reduced(context);
    final clamped = current.clamp(0, _labels.length - 1);

    return Semantics(
      label: 'Step ${clamped + 1} of 5, ${_labels[clamped]}',
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'STEP ${clamped + 1} OF 5 · ${_labels[clamped].toUpperCase()}',
              style: textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
                color: AppColors.brand700,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (var i = 0; i < _labels.length; i++) ...[
                  if (i > 0) const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: SizedBox(
                            height: 4,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                const ColoredBox(color: AppColors.n200),
                                if (i <= clamped)
                                  TweenAnimationBuilder<double>(
                                    tween: Tween(
                                      begin: (i < clamped || reduced) ? 1 : 0,
                                      end: 1,
                                    ),
                                    duration: const Duration(milliseconds: 600),
                                    curve: AppMotion.ease,
                                    builder: (context, v, _) =>
                                        FractionallySizedBox(
                                          alignment: Alignment.centerLeft,
                                          widthFactor: v,
                                          child: const ColoredBox(
                                            color: AppColors.brand500,
                                          ),
                                        ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _labels[i],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            fontWeight: i == clamped
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: i <= clamped
                                ? AppColors.ink
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// White card with the Scalyx shadow, an icon badge, a title and an
/// optional pill, then [child].
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.pill,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? pill;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final subtitle = this.subtitle;
    final pill = this.pill;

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
              IconBadge(icon: icon),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              if (pill != null) SoftPill(text: pill),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Brand-tinted circle holding an icon, used as a section marker.
class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    this.size = 40,
    this.color = AppColors.brand700,
    this.background = AppColors.brand50,
  });

  final IconData icon;
  final double size;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, size: size * 0.5, color: color),
    );
  }
}

/// Small rounded label, e.g. "Optional" or "Ready".
class SoftPill extends StatelessWidget {
  const SoftPill({
    super.key,
    required this.text,
    this.icon,
    this.color = AppColors.textSecondary,
    this.background = AppColors.surfaceMuted,
  });

  final String text;
  final IconData? icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Camera viewfinder: brand-orange corner brackets that gently breathe
/// around [child].
class Viewfinder extends StatelessWidget {
  const Viewfinder({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    Widget corners = const CustomPaint(painter: _CornerPainter());
    if (AppMotion.loops && !AppMotion.reduced(context)) {
      corners = corners
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scaleXY(
            begin: 1,
            end: 0.97,
            duration: 1600.ms,
            curve: Curves.easeInOut,
          )
          .fade(begin: 1, end: 0.55, duration: 1600.ms);
    }
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(child: IgnorePointer(child: corners)),
      ],
    );
  }
}

class _CornerPainter extends CustomPainter {
  const _CornerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const inset = 16.0;
    const len = 26.0;
    final paint = Paint()
      ..color = AppColors.brand500
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final l = inset, t = inset;
    final r = size.width - inset, b = size.height - inset;
    final path = Path()
      ..moveTo(l, t + len)
      ..lineTo(l, t)
      ..lineTo(l + len, t)
      ..moveTo(r - len, t)
      ..lineTo(r, t)
      ..lineTo(r, t + len)
      ..moveTo(r, b - len)
      ..lineTo(r, b)
      ..lineTo(r - len, b)
      ..moveTo(l + len, b)
      ..lineTo(l, b)
      ..lineTo(l, b - len);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
