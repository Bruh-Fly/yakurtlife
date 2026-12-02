import 'dart:io';
import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/language_provider.dart';
import '../services/api_exception.dart';
import '../services/gemini_service.dart';
import '../theme/app_theme.dart';
import 'result_screen.dart';
import 'subscription_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key, this.mealType});

  final String? mealType;

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver {
  final _picker = ImagePicker();
  CameraController? _cameraController;
  String? _cameraErrorKey;
  bool _initializingCamera = false;

  bool _analyzing = false;
  bool _calculatingStage = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _cameraController;
    if (controller == null) {
      return;
    }
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _cameraController = null;
      controller.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initializeCamera();
    }
  }

  Future<void> _initializeCamera() async {
    if (_cameraController != null || _initializingCamera || !mounted) {
      return;
    }
    _initializingCamera = true;
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) {
          setState(() => _cameraErrorKey = 'no_device');
        }
        return;
      }
      final camera = cameras.firstWhere(
        (value) => value.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _cameraController = controller;
        _cameraErrorKey = null;
      });
    } on CameraException catch (error) {
      if (mounted) {
        setState(() => _cameraErrorKey = _cameraErrorCode(error));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _cameraErrorKey = 'open_failed');
      }
    } finally {
      _initializingCamera = false;
    }
  }

  String _cameraErrorCode(CameraException error) {
    final code = error.code.toLowerCase();
    if (code.contains('permission') || code.contains('denied')) {
      return 'permission';
    }
    return 'open_failed';
  }

  String _cameraErrorText(AppLocalizations l10n, String code) => switch (code) {
        'no_device' => l10n.cameraNoDevice,
        'permission' => l10n.cameraPermissionDenied,
        _ => l10n.cameraOpenFailed,
      };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.cameraBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          _buildBg(p),
          SafeArea(child: _buildBody(context)),
          if (_analyzing) _buildOverlay(context),
        ],
      ),
    );
  }

  Widget _buildBg(AppPalette p) => Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.4,
            colors: [p.brand.withValues(alpha: 0.22), p.cameraBackground],
          ),
        ),
      );

  Widget _buildBody(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final onDark = p.cameraOnDark;
    final onDarkMuted = onDark.withValues(alpha: 0.72);
    final onDarkSubtle = onDark.withValues(alpha: 0.56);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                tooltip: l10n.back,
                style: IconButton.styleFrom(
                  backgroundColor: onDark.withValues(alpha: 0.12),
                  foregroundColor: onDark,
                ),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: onDark,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                child: Text(
                  l10n.cameraTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: onDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final controller = _cameraController;
              final previewWidth = math.min(constraints.maxWidth - 36, 390.0);
              final previewHeight = math
                  .max(
                    160.0,
                    math.min(
                      constraints.maxHeight - 96,
                      previewWidth * 4 / 3,
                    ),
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
                                  child: _ScanFrame(color: p.brand),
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
                                if (_cameraErrorKey == null)
                                  CircularProgressIndicator(color: p.brand)
                                else
                                  Icon(
                                    Icons.no_photography_outlined,
                                    color: onDarkSubtle,
                                    size: 42,
                                  ),
                                const SizedBox(height: 14),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 22,
                                  ),
                                  child: Text(
                                    _cameraErrorKey == null
                                        ? l10n.cameraOpening
                                        : _cameraErrorText(
                                            l10n,
                                            _cameraErrorKey!,
                                          ),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: onDarkMuted,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                if (_cameraErrorKey != null)
                                  TextButton(
                                    onPressed: _initializeCamera,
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
                          style: TextStyle(
                            color: onDarkMuted,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          l10n.cameraAiNote,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: onDarkSubtle,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _sideBtn(
                p,
                Icons.photo_library_rounded,
                l10n.cameraGallery,
                _pickGallery,
              ),
              _captureBtn(p, l10n),
              _sideBtn(
                p,
                Icons.lightbulb_outline_rounded,
                l10n.cameraTips,
                _showTips,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _captureBtn(AppPalette p, AppLocalizations l10n) => Semantics(
        button: true,
        label: l10n.takePhoto,
        child: GestureDetector(
          onTap: _analyzing ? null : _capturePhoto,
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
            child: Icon(Icons.camera_alt_rounded, color: p.onBrand, size: 34),
          ),
        ),
      );

  Widget _sideBtn(
    AppPalette p,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    final onDark = p.cameraOnDark;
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
            Text(
              label,
              style: TextStyle(color: onDarkMuted, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverlay(BuildContext context) {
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
            _calculatingStage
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

  Future<void> _pickGallery() async {
    HapticFeedback.mediumImpact();
    final l10n = context.l10n;
    XFile? picked;
    try {
      picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
        maxHeight: 1200,
      );
    } catch (_) {
      if (mounted) {
        _showError(l10n.cameraGalleryFailed);
      }
      return;
    }
    if (picked == null || !mounted) {
      return;
    }
    await _analyzeImage(File(picked.path));
  }

  Future<void> _capturePhoto() async {
    HapticFeedback.mediumImpact();
    final l10n = context.l10n;
    final camera = _cameraController;
    if (camera == null ||
        !camera.value.isInitialized ||
        camera.value.isTakingPicture) {
      _showError(
        _cameraErrorKey != null
            ? _cameraErrorText(l10n, _cameraErrorKey!)
            : l10n.cameraNotReady,
      );
      return;
    }
    try {
      final photo = await camera.takePicture();
      if (mounted) {
        await _analyzeImage(File(photo.path));
      }
    } on CameraException catch (error) {
      if (mounted) {
        _showError(_cameraErrorText(l10n, _cameraErrorCode(error)));
      }
    } catch (_) {
      if (mounted) {
        _showError(l10n.cameraCaptureFailed);
      }
    }
  }

  Future<File> _jpegForUpload(File source, AppLocalizations l10n) async {
    final directory = await getTemporaryDirectory();
    final outputPath =
        '${directory.path}${Platform.pathSeparator}yakurtlife_food_${DateTime.now().microsecondsSinceEpoch}.jpg';
    final compressed = await FlutterImageCompress.compressAndGetFile(
      source.absolute.path,
      outputPath,
      minWidth: 1600,
      minHeight: 1600,
      quality: 88,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
    if (compressed != null) {
      final jpeg = File(compressed.path);
      if (await jpeg.exists() && await jpeg.length() > 0) {
        return jpeg;
      }
    }

    final format = await _imageFormat(source);
    if (format != null) {
      final normalized = File(
        '${directory.path}${Platform.pathSeparator}yakurtlife_food_${DateTime.now().microsecondsSinceEpoch}.$format',
      );
      return normalized.writeAsBytes(await source.readAsBytes(), flush: true);
    }
    if (compressed != null) {
      throw ApiException(
        code: 'invalid_image',
        userMessage: l10n.cameraEmptyConverted,
      );
    }
    throw ApiException(
      code: 'invalid_image',
      userMessage: l10n.cameraUnsupportedImage,
    );
  }

  Future<String?> _imageFormat(File file) async {
    final raf = await file.open();
    try {
      final bytes = await raf.read(12);
      if (bytes.length >= 3 &&
          bytes[0] == 0xff &&
          bytes[1] == 0xd8 &&
          bytes[2] == 0xff) {
        return 'jpg';
      }
      if (bytes.length >= 8 &&
          bytes[0] == 0x89 &&
          bytes[1] == 0x50 &&
          bytes[2] == 0x4e &&
          bytes[3] == 0x47) {
        return 'png';
      }
      if (bytes.length >= 12 &&
          String.fromCharCodes(bytes.sublist(0, 4)) == 'RIFF' &&
          String.fromCharCodes(bytes.sublist(8, 12)) == 'WEBP') {
        return 'webp';
      }
      return null;
    } finally {
      await raf.close();
    }
  }

  Future<void> _analyzeImage(File source) async {
    if (!mounted) {
      return;
    }
    final language = context.read<LanguageProvider>().code;
    final gemini = context.read<GeminiService>();
    final l10n = context.l10n;

    setState(() {
      _analyzing = true;
      _calculatingStage = false;
    });

    try {
      final jpeg = await _jpegForUpload(source, l10n);
      if (!mounted) {
        return;
      }
      setState(() => _calculatingStage = true);

      final result = await gemini.analyzeFood(jpeg, language: language);

      if (!mounted) {
        return;
      }
      setState(() => _analyzing = false);

      await Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(
            result: result,
            imageFile: jpeg,
            mealType: widget.mealType,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _analyzing = false);
      final isRateLimited =
          error is ApiException && error.code == 'rate_limited';
      final message = error is ApiException && error.code == 'invalid_image'
          ? error.userMessage
          : L10nHelpers.apiError(l10n, error);
      _showError(message, isDailyLimit: isRateLimited);
    }
  }

  void _showError(String message, {bool isDailyLimit = false}) {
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

  void _showTips() {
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
                for (final tip in tips) _tipRow(p, tip),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tipRow(AppPalette p, String tip) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.check_circle_rounded, color: p.success, size: 18),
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
      );
}

class _ScanFrame extends StatelessWidget {
  const _ScanFrame({required this.color});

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
      canvas.drawLine(Offset.zero, Offset(0, h), paint);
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
