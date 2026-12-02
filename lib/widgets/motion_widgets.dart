import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

bool shouldReduceMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context);

Duration motionDuration(BuildContext context, Duration normal) =>
    shouldReduceMotion(context) ? Duration.zero : normal;

/// Smoothly animates a circular progress ring with `TweenAnimationBuilder`,
/// snapping immediately when the system "reduce motion" setting is active.
class AnimatedProgressRing extends StatelessWidget {
  const AnimatedProgressRing({
    super.key,
    required this.value,
    required this.color,
    required this.backgroundColor,
    this.strokeWidth = 9,
    this.duration = const Duration(milliseconds: 420),
  });

  final double value;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final target = value.clamp(0.0, 1.0);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: target),
      duration: motionDuration(context, duration),
      curve: Curves.easeOutCubic,
      builder: (_, animatedValue, __) => CircularProgressIndicator(
        value: animatedValue,
        strokeWidth: strokeWidth,
        backgroundColor: backgroundColor,
        color: color,
      ),
    );
  }
}

/// Smoothly animates a linear progress bar with `TweenAnimationBuilder`,
/// snapping immediately when the system "reduce motion" setting is active.
class AnimatedProgressBar extends StatelessWidget {
  const AnimatedProgressBar({
    super.key,
    required this.value,
    required this.color,
    required this.backgroundColor,
    this.minHeight = 7,
    this.borderRadius = 8,
    this.duration = const Duration(milliseconds: 360),
  });

  final double value;
  final Color color;
  final Color backgroundColor;
  final double minHeight;
  final double borderRadius;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final target = value.clamp(0.0, 1.0);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: target),
      duration: motionDuration(context, duration),
      curve: Curves.easeOutCubic,
      builder: (_, animatedValue, __) => ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: LinearProgressIndicator(
          value: animatedValue,
          minHeight: minHeight,
          color: color,
          backgroundColor: backgroundColor,
        ),
      ),
    );
  }
}

/// Wraps a tappable child with a subtle `AnimatedScale` bounce and
/// `HapticFeedback.lightImpact()`. Automatically disables scale animation
/// when `MediaQuery.disableAnimationsOf(context)` is true.
class BounceTapScale extends StatefulWidget {
  const BounceTapScale({
    super.key,
    required this.onTap,
    required this.child,
    this.borderRadius,
    this.pressedScale = 0.90,
  });

  final VoidCallback? onTap;
  final Widget child;
  final BorderRadius? borderRadius;
  final double pressedScale;

  @override
  State<BounceTapScale> createState() => _BounceTapScaleState();
}

class _BounceTapScaleState extends State<BounceTapScale> {
  bool _pressed = false;

  void _handleTap() {
    final callback = widget.onTap;
    if (callback == null) {
      return;
    }
    HapticFeedback.lightImpact();
    if (!shouldReduceMotion(context)) {
      setState(() => _pressed = true);
      Future<void>.delayed(const Duration(milliseconds: 110), () {
        if (mounted) {
          setState(() => _pressed = false);
        }
      });
    }
    callback();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = shouldReduceMotion(context);
    return AnimatedScale(
      scale: (!reduce && _pressed) ? widget.pressedScale : 1.0,
      duration: reduce ? Duration.zero : const Duration(milliseconds: 120),
      curve: Curves.easeOutCubic,
      child: InkWell(
        borderRadius: widget.borderRadius,
        onTap: widget.onTap == null ? null : _handleTap,
        child: widget.child,
      ),
    );
  }
}
