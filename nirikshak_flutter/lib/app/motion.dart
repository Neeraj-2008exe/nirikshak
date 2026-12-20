// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'theme.dart';

/// Motion tokens copied from the Scalyx site (styles/tokens.css, motion.tsx):
/// reveals are a 450 ms fade with an 8 px rise on cubic-bezier(0.22, 1, 0.36, 1).
abstract final class AppMotion {
  static const Curve ease = Cubic(0.22, 1, 0.36, 1);
  static const Duration hover = Duration(milliseconds: 120);
  static const Duration popover = Duration(milliseconds: 200);
  static const Duration sheet = Duration(milliseconds: 300);
  static const Duration reveal = Duration(milliseconds: 450);

  /// Gap between items in a staggered list.
  static const Duration staggerGap = Duration(milliseconds: 60);

  /// Only the first few items stagger; later ones would wait too long.
  static const int maxStagger = 8;

  /// Endless effects (live pulse, scanning sweep). Off by default so widget
  /// tests can `pumpAndSettle`; `main()` switches it on for the real app.
  static bool loops = false;

  /// True when the user asked the OS to reduce motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// Fades and lifts [child] into place once, like Scalyx's `<Reveal>`.
/// Pass [index] to stagger items in a list.
class Reveal extends StatelessWidget {
  const Reveal({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.offset = 8,
  });

  final Widget child;
  final int index;
  final Duration delay;
  final double offset;

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) return child;
    final step = index.clamp(0, AppMotion.maxStagger);
    return child
        .animate(delay: delay + AppMotion.staggerGap * step)
        .fadeIn(duration: AppMotion.reveal, curve: AppMotion.ease)
        .moveY(
          begin: offset,
          end: 0,
          duration: AppMotion.reveal,
          curve: AppMotion.ease,
        );
  }
}

/// Springs [child] in from 85 % scale: used for the verdict badge.
class PopIn extends StatelessWidget {
  const PopIn({super.key, required this.child, this.delay = Duration.zero});

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) return child;
    return child
        .animate(delay: delay)
        .fadeIn(duration: AppMotion.sheet)
        .scaleXY(
          begin: 0.85,
          end: 1,
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeOutBack,
        );
  }
}

/// Counts a number up from zero, e.g. a store's risk score.
class CountUp extends StatelessWidget {
  const CountUp({
    super.key,
    required this.value,
    this.decimals = 1,
    this.prefix = '',
    this.style,
    this.duration = const Duration(milliseconds: 900),
  });

  final double value;
  final int decimals;
  final String prefix;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) {
      return Text('$prefix${value.toStringAsFixed(decimals)}', style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: duration,
      curve: AppMotion.ease,
      builder: (context, v, _) =>
          Text('$prefix${v.toStringAsFixed(decimals)}', style: style),
    );
  }
}

/// A brand-orange dot with a soft ring that pulses, like the Scalyx live dot.
class PulseDot extends StatelessWidget {
  const PulseDot({super.key, this.size = 8, this.color = AppColors.brand500});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
    if (!AppMotion.loops || AppMotion.reduced(context)) return dot;
    return SizedBox.square(
      dimension: size * 2.5,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.35),
                  shape: BoxShape.circle,
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .scaleXY(
                begin: 1,
                end: 2.5,
                duration: 1400.ms,
                curve: AppMotion.ease,
              )
              .fadeOut(duration: 1400.ms),
          dot,
        ],
      ),
    );
  }
}

/// Sweeps a soft brand-tinted shimmer across [child] while work is running,
/// e.g. over the pack photo while Claude reads the label.
class ScanShimmer extends StatelessWidget {
  const ScanShimmer({super.key, required this.child, this.active = true});

  final Widget child;
  final bool active;

  @override
  Widget build(BuildContext context) {
    if (!active || !AppMotion.loops || AppMotion.reduced(context)) {
      return child;
    }
    return child
        .animate(onPlay: (c) => c.repeat())
        .shimmer(
          duration: 1800.ms,
          color: AppColors.brand100,
          angle: 0.4,
        );
  }
}

/// Lifts a card slightly and adds the Scalyx card shadow while pressed.
class PressableCard extends StatefulWidget {
  const PressableCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<PressableCard> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onTap == null ? null : (_) => _set(true),
      onTapUp: widget.onTap == null ? null : (_) => _set(false),
      onTapCancel: () => _set(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.985 : 1,
        duration: AppMotion.hover,
        curve: AppMotion.ease,
        child: AnimatedContainer(
          duration: AppMotion.popover,
          curve: AppMotion.ease,
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.border),
            boxShadow: _down ? AppShadows.modal : AppShadows.card,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
