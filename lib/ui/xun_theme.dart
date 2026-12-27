import 'package:fl_clash/common/constant.dart' show defaultPrimaryColor;
import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

abstract final class XunTheme {
  static const chestnut = Color(0xFF6A3B24);
  static const _deepBrown = Color(0xFF42291C);
  static const _daySecondary = Color(0xFF725B4F);
  static const paper = Color(0xFFFAF9F7);
  static const canvas = Color(0xFFF5F4F1);
  static const charcoal = Color(0xFF22201E);
  static const caramel = Color(0xFFE8B581);
  static const cream = Color(0xFFEEE6DA);
  static const _dayInversePrimary = Color(0xFFECECEA);
  static const _disabled = Color(0xFFE8E8E6);

  static ColorScheme scheme({
    required Brightness brightness,
    required Color seedColor,
    ColorStyle style = ColorStyle.vivid,
  }) {
    // Keep the stored upstream seed and the earlier XUN preset interchangeable.
    final warm =
        style == ColorStyle.vivid &&
        (seedColor == const Color(defaultPrimaryColor) ||
            seedColor == chestnut);
    final base = seededColorScheme(
      seedColor: !warm
          ? seedColor
          : brightness == Brightness.dark
          ? caramel
          : chestnut,
      brightness: brightness,
      style: style,
    );
    if (!warm) return base;
    if (brightness == Brightness.dark) {
      return base.copyWith(
        primary: caramel,
        onPrimary: _deepBrown,
        surface: charcoal,
        surfaceContainerLowest: const Color(0xFF1A1817),
        surfaceContainerLow: const Color(0xFF282523),
        surfaceContainer: const Color(0xFF322F2C),
        surfaceContainerHigh: const Color(0xFF413C37),
        surfaceContainerHighest: const Color(0xFF514A45),
        surfaceBright: const Color(0xFF5A534D),
        onSurface: cream,
        onSurfaceVariant: const Color(0xFFBFB4A9),
        outline: const Color(0xFFA99E93),
        outlineVariant: const Color(0xFF514A45),
        inverseSurface: cream,
        onInverseSurface: _deepBrown,
        inversePrimary: chestnut,
        error: const Color(0xFFFF928B),
        onError: const Color(0xFF430D12),
        statusFills: const StatusFills(
          success: Color(0xFF203F30),
          onSuccess: Color(0xFF82DDA2),
          warning: Color(0xFF4C361F),
          onWarning: Color(0xFFFFC989),
          error: Color(0xFF52292A),
          onError: Color(0xFFFFAAA4),
        ),
      );
    }
    return base.copyWith(
      primary: chestnut,
      onPrimary: paper,
      surface: paper,
      surfaceBright: Colors.white,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: const Color(0xFFF7F7F6),
      surfaceContainer: canvas,
      surfaceContainerHigh: const Color(0xFFEFEEEB),
      surfaceContainerHighest: const Color(0xFFE8E6E1),
      onSurface: _deepBrown,
      onSurfaceVariant: _daySecondary,
      outline: const Color(0xFF836E60),
      outlineVariant: _disabled,
      inverseSurface: _deepBrown,
      onInverseSurface: paper,
      inversePrimary: _dayInversePrimary,
      error: const Color(0xFFCF222E),
      onError: Colors.white,
      statusFills: const StatusFills(
        success: Color(0xFFE9F4EC),
        onSuccess: Color(0xFF186D35),
        warning: Color(0xFFFFF1DE),
        onWarning: Color(0xFF994608),
        error: Color(0xFFFDEDEC),
        onError: Color(0xFFB62130),
      ),
    );
  }
}
