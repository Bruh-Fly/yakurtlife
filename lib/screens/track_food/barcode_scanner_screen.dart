import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen>
    with WidgetsBindingObserver {
  MobileScannerController? _controller;
  PermissionStatus? _permissionStatus;
  bool _checkingPermission = true;
  bool _handled = false;
  bool _torchOn = false;
  String? _lastValue;
  DateTime? _lastDetectedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _requestCameraPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        _permissionStatus != PermissionStatus.granted) {
      _requestCameraPermission(requestIfDenied: false);
    }
  }

  Future<void> _requestCameraPermission({bool requestIfDenied = true}) async {
    if (kIsWeb) {
      if (mounted) {
        setState(() {
          _permissionStatus = PermissionStatus.denied;
          _checkingPermission = false;
        });
      }
      return;
    }
    var status = await Permission.camera.status;
    if (requestIfDenied && !status.isGranted && !status.isPermanentlyDenied) {
      status = await Permission.camera.request();
    }
    if (!mounted) {
      return;
    }
    if (status.isGranted && _controller == null) {
      _controller = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        detectionTimeoutMs: 1200,
        formats: const [
          BarcodeFormat.ean13,
          BarcodeFormat.ean8,
          BarcodeFormat.upcA,
          BarcodeFormat.upcE,
          BarcodeFormat.code128,
        ],
      );
    }
    setState(() {
      _permissionStatus = status;
      _checkingPermission = false;
    });
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled || !mounted) {
      return;
    }
    String? raw;
    for (final barcode in capture.barcodes) {
      final candidate = barcode.rawValue?.trim();
      if (candidate != null && candidate.isNotEmpty) {
        raw = candidate;
        break;
      }
    }
    if (raw == null) {
      return;
    }
    final now = DateTime.now();
    if (_lastValue == raw &&
        _lastDetectedAt != null &&
        now.difference(_lastDetectedAt!) < const Duration(seconds: 2)) {
      return;
    }
    _lastValue = raw;
    _lastDetectedAt = now;
    _handled = true;
    HapticFeedback.mediumImpact();
    await _controller?.stop();
    if (mounted) {
      Navigator.pop(context, raw);
    }
  }

  Future<void> _enterCodeManually() async {
    final l10n = context.l10n;
    final controller = TextEditingController();
    String? code;
    try {
      code = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.barcodeLookupTitle),
          content: TextField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.barcodeInputLabel),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: Text(l10n.lookupAction),
            ),
          ],
        ),
      );
    } finally {
      controller.dispose();
    }
    if (code != null && code.isNotEmpty && mounted) {
      await _controller?.stop();
      if (mounted) {
        Navigator.pop(context, code);
      }
    }
  }

  Future<void> _toggleTorch() async {
    final controller = _controller;
    if (controller == null) {
      return;
    }
    await controller.toggleTorch();
    if (mounted) {
      setState(() => _torchOn = !_torchOn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final granted = _permissionStatus?.isGranted == true && _controller != null;

    return Scaffold(
      backgroundColor: granted ? p.cameraBackground : p.background,
      appBar: AppBar(
        title: Text(l10n.barcodeScannerTitle),
        actions: [
          if (granted)
            IconButton(
              tooltip: l10n.barcodeToggleFlash,
              onPressed: _toggleTorch,
              icon: Icon(
                _torchOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _checkingPermission
            ? Center(child: CircularProgressIndicator(color: p.brand))
            : granted
                ? _buildScannerView(p, l10n)
                : _buildPermissionFallback(p, l10n),
      ),
    );
  }

  Widget _buildScannerView(AppPalette p, AppLocalizations l10n) {
    return Stack(
      fit: StackFit.expand,
      children: [
        MobileScanner(
          controller: _controller!,
          onDetect: _onDetect,
          errorBuilder: (_, __) => _buildPermissionFallback(p, l10n),
        ),
        IgnorePointer(
          child: Center(
            child: Container(
              width: 260,
              height: 156,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: p.brand, width: 3),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            color: p.scrim.withValues(alpha: 0.72),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.barcodeScannerHint,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.cameraOnDark, fontSize: 13),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: p.cameraOnDark,
                      side: BorderSide(
                        color: p.cameraOnDark.withValues(alpha: 0.45),
                      ),
                    ),
                    onPressed: _enterCodeManually,
                    icon: const Icon(Icons.keyboard_outlined),
                    label: Text(l10n.barcodeEnterManually),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPermissionFallback(AppPalette p, AppLocalizations l10n) {
    final permanent = _permissionStatus?.isPermanentlyDenied == true ||
        _permissionStatus?.isRestricted == true;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.qr_code_scanner_rounded, color: p.brand, size: 52),
              const SizedBox(height: 14),
              Text(
                permanent
                    ? l10n.barcodeCameraPermanentlyDenied
                    : l10n.barcodeCameraDenied,
                textAlign: TextAlign.center,
                style: TextStyle(color: p.textSecondary, height: 1.45),
              ),
              const SizedBox(height: 20),
              if (permanent)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: openAppSettings,
                    icon: const Icon(Icons.settings_outlined),
                    label: Text(l10n.openSettingsAction),
                  ),
                )
              else
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _requestCameraPermission,
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: Text(l10n.retry),
                  ),
                ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _enterCodeManually,
                  icon: const Icon(Icons.keyboard_outlined),
                  label: Text(l10n.barcodeEnterManually),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
