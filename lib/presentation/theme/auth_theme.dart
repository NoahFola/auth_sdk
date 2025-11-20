import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

class MyTheme {
  static Future<Map<String, ThemeData>> fromImage(String assetPath) async {
    final palette = await PaletteGenerator.fromImageProvider(
      AssetImage(assetPath),
      maximumColorCount: 20,
    );

    // Base colors from image
    final basePrimary = palette.dominantColor?.color ?? Colors.blue;
    final baseSecondary = palette.vibrantColor?.color ?? Colors.amber;

    // Function to tweak brightness for dark mode
    Color adjustBrightness(Color color, double amount) {
      final hsl = HSLColor.fromColor(color);
      final adjusted = hsl.withLightness(
        (hsl.lightness * amount).clamp(0.0, 1.0),
      );
      return adjusted.toColor();
    }

    final light = ThemeData(
      colorScheme: ColorScheme.light(
        primary: basePrimary,
        secondary: baseSecondary,
      ),
    );

    final dark = ThemeData(
      colorScheme: ColorScheme.dark(
        primary: adjustBrightness(basePrimary, 0.6),
        secondary: adjustBrightness(baseSecondary, 0.6),
      ),
    );

    return {'light': light, 'dark': dark};
  }
  
}

