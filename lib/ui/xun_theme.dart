import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

/// LangAlpha Web's paper, ink and annotation roles, mapped to Prism surfaces.
abstract final class XunTheme {
  static const chestnutValue = 0xFF6A3B24;
  static const chestnut = Color(chestnutValue);
  static const ink = Color(0xFF1F1D1A);
  static const _deepBrown = Color(0xFF42291C);
  static const _daySecondary = Color(0xFF725B4F);
  static const paper = Color(0xFFFAF9F7);
  static const canvas = Color(0xFFF5F4F1);
  static const charcoal = Color(0xFF22201E);
  static const caramel = Color(0xFFE8B581);
  static const cream = Color(0xFFEEE6DA);
  static const sidebarSelection = Color(0x52935B35);
  static const amber = Color(0xFFD07D33);
  static const apricot = Color(0xFFE9954A);
  static const connected = Color(0xFF1A7F37);
  static const _dayInversePrimary = Color(0xFFECECEA);
  static const _disabled = Color(0xFFE8E8E6);
  static const _disabledInk = Color(0xFF867568);
  static const _buttonCorner = 12.0;

  static ColorScheme scheme({
    required Brightness brightness,
    Color seedColor = chestnut,
    ColorStyle style = ColorStyle.vivid,
  }) {
    // Existing XUN preferences may still carry the original ink preset.
    final standard = seedColor == chestnut || seedColor == ink;
    final preset = style != ColorStyle.vivid
        ? ink
        : brightness == Brightness.dark
        ? caramel
        : chestnut;
    final base = seededColorScheme(
      seedColor: standard ? preset : seedColor,
      brightness: brightness,
      style: style,
    );
    if (style != ColorStyle.vivid) {
      return base.copyWith(
        error: brightness == Brightness.dark
            ? const Color(0xFFFF928B)
            : const Color(0xFFCF222E),
        onError: brightness == Brightness.dark
            ? const Color(0xFF430D12)
            : Colors.white,
      );
    }
    if (brightness == Brightness.dark) {
      return base.copyWith(
        primary: standard ? caramel : base.primary,
        onPrimary: standard ? _deepBrown : base.onPrimary,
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
        inversePrimary: standard ? chestnut : base.inversePrimary,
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
      primary: standard ? chestnut : base.primary,
      onPrimary: standard ? paper : base.onPrimary,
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
      inversePrimary: standard ? _dayInversePrimary : base.inversePrimary,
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

  static final _shape = AppShape.all(_buttonCorner);
  static final _light = _buttons(false);
  static final _dark = _buttons(true);

  static ButtonThemeData buttons(Brightness brightness) =>
      brightness == Brightness.dark ? _dark : _light;

  static ButtonThemeData _buttons(bool dark) => ButtonThemeData(
    text: ButtonStyle(shape: _shape),
    outlined: ButtonStyle(shape: _shape),
    filled: ButtonStyle(
      shape: _shape,
      backgroundColor: WidgetStateProperty<Color?>.fromMap({
        WidgetState.disabled: dark ? const Color(0xFF49423C) : _disabled,
        WidgetState.any: null,
      }),
      foregroundColor: WidgetStateProperty<Color?>.fromMap({
        WidgetState.disabled: dark ? const Color(0xFFB6AA9F) : _disabledInk,
        WidgetState.any: null,
      }),
      overlayColor: WidgetStateProperty<Color?>.fromMap({
        WidgetState.hovered: dark
            ? const Color(0x24FFF1D9)
            : const Color(0x19FFFFFF),
        WidgetState.any: null,
      }),
    ),
  );
}

extension XunColors on ColorScheme {
  Color get marker =>
      brightness == Brightness.dark ? XunTheme.apricot : XunTheme.amber;

  Color get linkStatus => brightness == Brightness.dark
      ? const Color(0xFF82DDA2)
      : XunTheme.connected;
}

class XunMarkerTheme extends StatelessWidget {
  const XunMarkerTheme({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Theme(
      data: theme.copyWith(
        colorScheme: scheme.copyWith(
          primary: scheme.marker,
          onPrimary: scheme.brightness == Brightness.light
              ? const Color(0xFF352116)
              : XunTheme._deepBrown,
        ),
      ),
      child: child,
    );
  }
}
