import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'motion_widgets.dart';

/// Lightweight shimmer-style placeholder using Flutter's built-in
/// `AnimationController` (no extra packages). Automatically stays static when
/// the system "reduce motion" setting is enabled.
class SkeletonBox extends StatefulWidget {
  const SkeletonBox({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.borderRadius = 12,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (shouldReduceMotion(context)) {
      _controller.stop();
      _controller.value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    if (shouldReduceMotion(context)) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: p.surfaceRaised,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      );
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Color.lerp(
            p.surfaceRaised,
            p.outline.withValues(alpha: 0.45),
            _controller.value,
          ),
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      ),
    );
  }
}

class RecipeListSkeleton extends StatelessWidget {
  const RecipeListSkeleton({super.key, this.count = 4});

  final int count;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      children: [
        for (var i = 0; i < count; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: p.outline, width: 1.4),
            ),
            child: const Row(
              children: [
                SkeletonBox(width: 112, height: 132, borderRadius: 18),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(height: 18, borderRadius: 8),
                      SizedBox(height: 8),
                      SkeletonBox(width: 130, height: 14, borderRadius: 6),
                      SizedBox(height: 16),
                      SkeletonBox(width: 96, height: 12, borderRadius: 6),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class ChartCardSkeleton extends StatelessWidget {
  const ChartCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      children: [
        for (var i = 0; i < 2; i++)
          Container(
            margin: EdgeInsets.only(bottom: i == 0 ? 14 : 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: p.outline),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 160, height: 16, borderRadius: 6),
                SizedBox(height: 14),
                SkeletonBox(height: 150, borderRadius: 14),
              ],
            ),
          ),
      ],
    );
  }
}
