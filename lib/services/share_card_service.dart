import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/l10n.dart';
import '../models/food_result.dart';
import '../models/meal_entry.dart';
import '../theme/app_theme.dart';
import 'meal_image_service.dart';

class ShareCardService {
  static Future<void> shareFoodAnalysis({
    required BuildContext context,
    required FoodResult result,
    required String imagePath,
  }) async {
    final l10n = context.l10n;
    final palette = context.palette;
    final direction = Directionality.of(context);
    final serving = result.servingGrams == null
        ? result.serving
        : '${result.serving} · ${result.servingGrams!.round()} g';
    final file = await _render(
      palette: palette,
      heading: result.name,
      subheading: serving,
      calories: result.calories,
      protein: result.protein,
      carbs: result.carbs,
      fat: result.fat,
      imagePath: imagePath,
      mealNames: const [],
      footer: l10n.shareAnalysisFooter,
      proteinLabel: l10n.protein,
      carbsLabel: l10n.carbohydrates,
      fatLabel: l10n.fat,
      kcalLabel: l10n.kcal,
      defaultQuote: l10n.shareDefaultQuote,
      todaysPlateLabel: l10n.shareTodaysPlate,
      direction: direction,
    );
    final caption = '${result.name} · ${result.calories} ${l10n.kcal} · '
        '${l10n.protein} ${result.protein.toStringAsFixed(1)} g · '
        '${l10n.carbohydrates} ${result.carbs.toStringAsFixed(1)} g · '
        '${l10n.fat} ${result.fat.toStringAsFixed(1)} g';
    await Share.shareXFiles(
      [XFile(file.path)],
      text: caption,
      subject: result.name,
    );
  }

  static Future<void> shareMeal({
    required BuildContext context,
    required String title,
    required List<MealEntry> meals,
    String? imagePath,
  }) async {
    final l10n = context.l10n;
    final palette = context.palette;
    final direction = Directionality.of(context);
    final calories = meals.fold<int>(0, (sum, meal) => sum + meal.calories);
    final protein = meals.fold<double>(0, (sum, meal) => sum + meal.protein);
    final carbs = meals.fold<double>(0, (sum, meal) => sum + meal.carbs);
    final fat = meals.fold<double>(0, (sum, meal) => sum + meal.fat);
    final file = await _render(
      palette: palette,
      heading: title,
      subheading: meals.isEmpty
          ? l10n.shareFreshStart
          : meals.map((m) => m.name).join(' · '),
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      imagePath: imagePath,
      mealNames: [for (final meal in meals) meal.name],
      footer: l10n.shareTrackedWith,
      proteinLabel: l10n.protein,
      carbsLabel: l10n.carbs,
      fatLabel: l10n.fat,
      kcalLabel: l10n.kcal,
      defaultQuote: l10n.shareDefaultQuote,
      todaysPlateLabel: l10n.shareTodaysPlate,
      direction: direction,
    );
    await Share.shareXFiles(
      [XFile(file.path)],
      text: '$title · $calories ${l10n.kcal}',
    );
  }

  static Future<void> shareSuccess({
    required BuildContext context,
    required DateTime date,
    required int calories,
    required int goal,
    required int meals,
    required int activeDays,
    required int greenDays,
    required double weightChange,
  }) async {
    final l10n = context.l10n;
    final palette = context.palette;
    final direction = Directionality.of(context);
    final dateStr = L10nHelpers.formatShortDate(context, date);
    final signedWeight =
        '${weightChange >= 0 ? '+' : ''}${L10nHelpers.formatDecimal(context, weightChange)}';
    final diff = (calories - goal).abs();
    final file = await _render(
      palette: palette,
      heading: l10n.shareCelebrateHeading,
      subheading: l10n.shareSuccessSub(dateStr, activeDays),
      calories: calories,
      protein: 0,
      carbs: 0,
      fat: 0,
      footer: l10n.shareSuccessFooter(meals, greenDays, signedWeight),
      imagePath: null,
      goal: goal,
      goalLine: l10n.shareKcalGoal(goal),
      goalDiffLine:
          calories >= goal ? l10n.shareAboveGoal(diff) : l10n.shareToGoal(diff),
      proteinLabel: l10n.protein,
      carbsLabel: l10n.carbs,
      fatLabel: l10n.fat,
      kcalLabel: l10n.kcal,
      defaultQuote: l10n.shareDefaultQuote,
      todaysPlateLabel: l10n.shareTodaysPlate,
      direction: direction,
    );
    await Share.shareXFiles(
      [XFile(file.path)],
      text: l10n.shareMyProgress,
    );
  }

  static Future<File> _render({
    required AppPalette palette,
    required String heading,
    required String subheading,
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
    required String footer,
    required String? imagePath,
    required String proteinLabel,
    required String carbsLabel,
    required String fatLabel,
    required String kcalLabel,
    required String defaultQuote,
    required String todaysPlateLabel,
    required TextDirection direction,
    int? goal,
    String? goalLine,
    String? goalDiffLine,
    List<String> mealNames = const [],
  }) async {
    const size = Size(1080, 1350);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final bounds = Offset.zero & size;
    final startAlign =
        direction == TextDirection.rtl ? TextAlign.right : TextAlign.left;

    canvas.drawRect(
      bounds,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.shareGradientStart,
            palette.shareGradientMid,
            palette.shareGradientEnd,
          ],
        ).createShader(bounds),
    );
    final card = RRect.fromRectAndRadius(
      const Rect.fromLTWH(54, 76, 972, 1258),
      const Radius.circular(56),
    );
    canvas.drawRRect(
      card,
      Paint()..color = palette.surface.withValues(alpha: .94),
    );

    if (imagePath != null) {
      final imageFile = File(imagePath);
      if (await imageFile.exists()) {
        try {
          final codec =
              await ui.instantiateImageCodec(await imageFile.readAsBytes());
          final frame = await codec.getNextFrame();
          codec.dispose();
          final image = frame.image;
          final target = RRect.fromRectAndRadius(
            const Rect.fromLTWH(92, 116, 896, 470),
            const Radius.circular(38),
          );
          canvas.save();
          canvas.clipRRect(target);
          final src = _coverRect(
            image.width.toDouble(),
            image.height.toDouble(),
            target.outerRect,
          );
          canvas.drawImageRect(
            image,
            src,
            target.outerRect,
            Paint()..filterQuality = FilterQuality.high,
          );
          canvas.restore();
          image.dispose();
        } catch (_) {}
      }
    } else {
      _text(
        canvas,
        '🥗',
        const Offset(465, 170),
        130,
        color: palette.textPrimary,
        direction: direction,
      );
      _text(
        canvas,
        defaultQuote,
        const Offset(130, 375),
        32,
        color: palette.textSecondary,
        maxWidth: 820,
        align: TextAlign.center,
        direction: direction,
      );
    }

    final titleY = imagePath == null ? 535.0 : 635.0;
    _text(
      canvas,
      heading,
      Offset(100, titleY),
      54,
      color: palette.textPrimary,
      weight: FontWeight.w800,
      maxWidth: 880,
      align: startAlign,
      direction: direction,
    );
    _text(
      canvas,
      subheading,
      Offset(100, titleY + 78),
      27,
      color: palette.textSecondary,
      maxWidth: 880,
      align: startAlign,
      direction: direction,
    );
    final kcalY = titleY + 175;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(94, kcalY, 892, 185),
        const Radius.circular(34),
      ),
      Paint()..color = palette.shareBanner,
    );
    _text(
      canvas,
      '$calories',
      Offset(135, kcalY + 30),
      72,
      color: palette.shareOnBanner,
      weight: FontWeight.w800,
      maxWidth: 810,
      align: startAlign,
      direction: direction,
    );
    _text(
      canvas,
      goal == null ? kcalLabel : (goalLine ?? kcalLabel),
      Offset(140, kcalY + 118),
      28,
      color: palette.shareOnBannerMuted,
      maxWidth: 800,
      align: startAlign,
      direction: direction,
    );

    if (goal != null && goalDiffLine != null) {
      _text(
        canvas,
        goalDiffLine,
        Offset(140, kcalY + 150),
        22,
        color: palette.shareOnBannerMuted,
        maxWidth: 800,
        align: startAlign,
        direction: direction,
      );
    } else {
      final macroY = kcalY + 220;
      _macro(
        canvas,
        palette,
        proteinLabel.toUpperCase(),
        '${protein.toStringAsFixed(1)} g',
        Offset(110, macroY),
        direction,
      );
      _macro(
        canvas,
        palette,
        carbsLabel.toUpperCase(),
        '${carbs.toStringAsFixed(1)} g',
        Offset(408, macroY),
        direction,
      );
      _macro(
        canvas,
        palette,
        fatLabel.toUpperCase(),
        '${fat.toStringAsFixed(1)} g',
        Offset(706, macroY),
        direction,
      );
      if (mealNames.isNotEmpty) {
        _text(
          canvas,
          todaysPlateLabel,
          const Offset(110, 1110),
          22,
          color: palette.shareAccent,
          weight: FontWeight.w700,
          maxWidth: 850,
          align: startAlign,
          direction: direction,
        );
        for (var i = 0; i < mealNames.length && i < 3; i++) {
          _text(
            canvas,
            '•  ${mealNames[i]}',
            Offset(112, 1148 + i * 40),
            24,
            color: palette.textPrimary,
            maxWidth: 820,
            align: startAlign,
            direction: direction,
          );
        }
      }
    }
    _text(
      canvas,
      footer,
      Offset(110, mealNames.isEmpty ? 1180 : 1280),
      21,
      color: palette.textSecondary,
      maxWidth: 850,
      align: startAlign,
      direction: direction,
    );

    final picture = recorder.endRecording();
    final image =
        await picture.toImage(size.width.toInt(), size.height.toInt());
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    picture.dispose();
    if (bytes == null) {
      throw StateError('Could not render share card.');
    }
    final directory = await getTemporaryDirectory();
    unawaited(MealImageService().cleanupOldShareFiles());
    final file = File(
      '${directory.path}/yakurtlife_share_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    return file;
  }

  static Rect _coverRect(double sourceWidth, double sourceHeight, Rect target) {
    final sourceRatio = sourceWidth / sourceHeight;
    final targetRatio = target.width / target.height;
    if (sourceRatio > targetRatio) {
      final width = sourceHeight * targetRatio;
      return Rect.fromLTWH((sourceWidth - width) / 2, 0, width, sourceHeight);
    }
    final height = sourceWidth / targetRatio;
    return Rect.fromLTWH(0, (sourceHeight - height) / 2, sourceWidth, height);
  }

  static void _macro(
    Canvas canvas,
    AppPalette palette,
    String label,
    String value,
    Offset origin,
    TextDirection direction,
  ) {
    final align =
        direction == TextDirection.rtl ? TextAlign.right : TextAlign.left;
    _text(
      canvas,
      value,
      origin,
      35,
      color: palette.textPrimary,
      weight: FontWeight.w700,
      maxWidth: 260,
      align: align,
      direction: direction,
    );
    _text(
      canvas,
      label,
      origin.translate(0, 47),
      18,
      color: palette.textSecondary,
      weight: FontWeight.w600,
      maxWidth: 260,
      align: align,
      direction: direction,
    );
  }

  static void _text(
    Canvas canvas,
    String text,
    Offset offset,
    double fontSize, {
    required Color color,
    FontWeight weight = FontWeight.w500,
    double? maxWidth,
    TextAlign align = TextAlign.left,
    required TextDirection direction,
  }) {
    final width = maxWidth ?? 850;
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          fontFamily: 'Inter',
        ),
      ),
      textDirection: direction,
      textAlign: align,
      maxLines: 2,
      ellipsis: '…',
    )..layout(maxWidth: width);
    painter.paint(canvas, offset);
  }
}
