import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../providers/language_provider.dart';
import '../services/api_exception.dart';
import '../services/gemini_service.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';
import 'camera/camera_image_helper.dart';
import 'camera/camera_preview_panel.dart';
import 'camera/camera_widgets.dart';
import 'result_screen.dart';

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
    return (code.contains('permission') || code.contains('denied'))
        ? 'permission'
        : 'open_failed';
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
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.4,
                colors: [p.brand.withValues(alpha: 0.22), p.cameraBackground],
              ),
            ),
          ),
          SafeArea(child: _buildBody(context)),
          if (_analyzing)
            CameraAnalyzingOverlay(calculatingStage: _calculatingStage),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final onDark = p.cameraOnDark;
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
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: onDark),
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
          child: CameraPreviewPanel(
            controller: _cameraController,
            errorText: _cameraErrorKey == null
                ? null
                : _cameraErrorText(l10n, _cameraErrorKey!),
            onRetry: _initializeCamera,
          ),
        ),
        CameraControlBar(
          analyzing: _analyzing,
          onGallery: _pickGallery,
          onCapture: _capturePhoto,
          onTips: () => showCameraTipsSheet(context),
        ),
      ],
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
        showCameraErrorDialog(context, l10n.cameraGalleryFailed);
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
      showCameraErrorDialog(
        context,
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
        showCameraErrorDialog(
          context,
          _cameraErrorText(l10n, _cameraErrorCode(error)),
        );
      }
    } catch (_) {
      if (mounted) {
        showCameraErrorDialog(context, l10n.cameraCaptureFailed);
      }
    }
  }

  Future<void> _analyzeImage(File source) async {
    if (!mounted) {
      return;
    }
    if (context.read<AppProvider>().isGuestMode) {
      await showGuestSignInDialog(
        context,
        featureName: context.l10n.guestFeatureAiScan,
      );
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
      final jpeg = await CameraImageHelper.prepareJpegForUpload(source, l10n);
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
      showCameraErrorDialog(context, message, isDailyLimit: isRateLimited);
    }
  }
}
