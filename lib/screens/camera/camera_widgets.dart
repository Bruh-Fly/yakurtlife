import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../subscription_screen.dart';

class CameraControlBar extends StatelessWidget {
  const CameraControlBar({
    super.key,
    required this.analyzing,
    required this.onGallery,
    required this.onCapture,
    required this.onTips,
  });

  final bool analyzing;
  final VoidCallback onGallery;
  final VoidCallback onCapture;
  final VoidCallback onTips;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _SideButton(
            icon: Icons.photo_library_rounded,
            label: l10n.cameraGallery,
            onTap: onGallery,
          ),
          Semantics(
            button: true,
            label: l10n.takePhoto,
            child: GestureDetector(
              onTap: analyzing ? null : onCapture,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.brand,
                  boxShadow: [
                    BoxShadow(
                      color: p.brand.withValues(alpha: 0.45),
                      blurRadius: 28,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.camera_alt_rounded,
                  color: p.onBrand,
                  size: 34,
                ),
              ),
            ),
          ),
          _SideButton(
            icon: Icons.lightbulb_outline_rounded,
            label: l10n.cameraTips,
            onTap: onTips,
          ),
        ],
      ),
    );
  }
}

class _SideButton extends StatelessWidget {
  const _SideButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onDark = context.palette.cameraOnDark;
    final onDarkMuted = onDark.withValues(alpha: 0.72);
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: onDark.withValues(alpha: 0.09),
                shape: BoxShape.circle,
                border: Border.all(color: onDark.withValues(alpha: 0.18)),
              ),
              child: Icon(icon, color: onDarkMuted, size: 24),
            ),
            const SizedBox(height: 6),
            Text(label, style: TextStyle(color: onDarkMuted, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class CameraAnalyzingOverlay extends StatelessWidget {
  const CameraAnalyzingOverlay({super.key, required this.calculatingStage});

  final bool calculatingStage;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final onDark = p.cameraOnDark;
    return Container(
      color: p.scrim.withValues(alpha: 0.88),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: CircularProgressIndicator(
              color: p.brand,
              backgroundColor: p.brand.withValues(alpha: 0.2),
              strokeWidth: 4,
            ),
          ),
          const SizedBox(height: 28),
          Text(
            l10n.cameraAnalyzing,
            style: TextStyle(
              color: onDark,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            calculatingStage
                ? l10n.cameraCalculating
                : l10n.cameraPreparingImage,
            style: TextStyle(
              color: onDark.withValues(alpha: 0.72),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

void showCameraErrorDialog(
  BuildContext context,
  String message, {
  bool isDailyLimit = false,
}) {
  final p = context.palette;
  final l10n = context.l10n;
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: p.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: p.error),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.errorTitle,
              style: TextStyle(color: p.textPrimary),
            ),
          ),
        ],
      ),
      content: Text(message, style: TextStyle(color: p.textSecondary)),
      actions: [
        if (isDailyLimit)
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const SubscriptionScreen(),
                ),
              );
            },
            child: Text(l10n.upgradePro, style: TextStyle(color: p.brand)),
          ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(l10n.close, style: TextStyle(color: p.brand)),
        ),
      ],
    ),
  );
}

void showCameraTipsSheet(BuildContext context) {
  final p = context.palette;
  final l10n = context.l10n;
  final tips = [
    l10n.cameraTip1,
    l10n.cameraTip2,
    l10n.cameraTip3,
    l10n.cameraTip4,
    l10n.cameraTip5,
    l10n.cameraTip6,
  ];
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: p.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (_) => SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: p.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '💡 ${l10n.cameraTipsTitle}',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              for (final tip in tips)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: p.success,
                        size: 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          tip,
                          style: TextStyle(
                            color: p.textSecondary,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class CameraScanFrame extends StatelessWidget {
  const CameraScanFrame({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 320,
        height: 320,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: _Corner(top: true, left: true, color: color),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: _Corner(top: true, left: false, color: color),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: _Corner(top: false, left: true, color: color),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: _Corner(top: false, left: false, color: color),
            ),
          ],
        ),
      );
}

class _Corner extends StatelessWidget {
  const _Corner({required this.top, required this.left, required this.color});

  final bool top;
  final bool left;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size(28, 28),
        painter: _CornerPainter(top: top, left: left, color: color),
      );
}

class _CornerPainter extends CustomPainter {
  _CornerPainter({required this.top, required this.left, required this.color});

  final bool top;
  final bool left;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    final h = size.height;

    if (top && left) {
      canvas.drawLine(Offset(0, h), Offset.zero, paint);
      canvas.drawLine(Offset.zero, Offset(w, 0), paint);
    }
    if (top && !left) {
      canvas.drawLine(Offset.zero, Offset(w, 0), paint);
      canvas.drawLine(Offset(w, 0), Offset(w, h), paint);
    }
    if (!top && left) {
      canvas.drawLine(Offset(0, h), Offset.zero, paint);
      canvas.drawLine(Offset(0, h), Offset(w, h), paint);
    }
    if (!top && !left) {
      canvas.drawLine(Offset(w, 0), Offset(w, h), paint);
      canvas.drawLine(Offset(w, h), Offset(0, h), paint);
    }
  }

  @override
  bool shouldRepaint(_CornerPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.top != top ||
      oldDelegate.left != left;
}
