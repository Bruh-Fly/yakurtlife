import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import 'camera_widgets.dart';

class CameraPreviewPanel extends StatelessWidget {
  const CameraPreviewPanel({
    super.key,
    required this.controller,
    required this.errorText,
    required this.onRetry,
  });

  final CameraController? controller;
  final String? errorText;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final onDark = p.cameraOnDark;
    final onDarkMuted = onDark.withValues(alpha: 0.72);
    final onDarkSubtle = onDark.withValues(alpha: 0.56);

    return LayoutBuilder(
      builder: (context, constraints) {
        final previewWidth = math.min(constraints.maxWidth - 36, 390.0);
        final previewHeight = math
            .max(
              160.0,
              math.min(constraints.maxHeight - 96, previewWidth * 4 / 3),
            )
            .toDouble();
        return Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controller?.value.isInitialized == true)
                  SizedBox(
                    width: previewWidth,
                    height: previewHeight,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CameraPreview(controller!),
                          IgnorePointer(
                            child: CameraScanFrame(color: p.brand),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SizedBox(
                    width: previewWidth,
                    height: previewHeight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: onDark.withValues(alpha: .06),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: p.brand.withValues(alpha: .55),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (errorText == null)
                            CircularProgressIndicator(color: p.brand)
                          else
                            Icon(
                              Icons.no_photography_outlined,
                              color: onDarkSubtle,
                              size: 42,
                            ),
                          const SizedBox(height: 14),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 22),
                            child: Text(
                              errorText ?? l10n.cameraOpening,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: onDarkMuted,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          if (errorText != null)
                            TextButton(
                              onPressed: onRetry,
                              child: Text(l10n.retry),
                            ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    l10n.cameraFrameHint,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: onDarkMuted, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    l10n.cameraAiNote,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: onDarkSubtle, fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
