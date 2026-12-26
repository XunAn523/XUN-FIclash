import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/xun_theme.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/hct/hct.dart';
import 'package:prism_ui/prism_ui.dart';

void main() {
  test(
    'XUN defaults pair a warm canvas with contrasting surfaces and actions',
    () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final light = container.read(genColorSchemeProvider(Brightness.light));
      final dark = container.read(genColorSchemeProvider(Brightness.dark));
      expect(SurfaceLevel.page.colorOf(light), XunTheme.canvas);
      expect(SurfaceLevel.card.colorOf(light), Colors.white);
      expect(light.primary, const Color(0xFF6A3B24));
      expect(light.onSurface, const Color(0xFF42291C));
      expect(light.onSurfaceVariant, const Color(0xFF725B4F));
      expect(light.onPrimary, XunTheme.paper);
      expect(light.inversePrimary, const Color(0xFFECECEA));
      expect(SurfaceLevel.page.colorOf(dark), const Color(0xFF22201E));
      expect(SurfaceLevel.card.colorOf(dark), const Color(0xFF322F2C));
      expect(SurfaceLevel.block.colorOf(dark), const Color(0xFF413C37));
      expect(dark.primary, const Color(0xFFE8B581));
      expect(dark.onPrimary, const Color(0xFF42291C));
      expect(dark.onSurface, const Color(0xFFEEE6DA));
      expect(dark.onSurfaceVariant, const Color(0xFFBFB4A9));
      expect(dark.inversePrimary, XunTheme.chestnut);
      final nightBase = seededColorScheme(
        seedColor: XunTheme.caramel,
        brightness: Brightness.dark,
      );
      expect(dark.primaryContainer, nightBase.primaryContainer);
      expect(dark.secondary, nightBase.secondary);
      expect(light.marker, isNot(light.primary));
      for (final scheme in [light, dark]) {
        final bg = scheme.primary.computeLuminance() + 0.05;
        final fg = scheme.onPrimary.computeLuminance() + 0.05;
        expect(bg > fg ? bg / fg : fg / bg, greaterThanOrEqualTo(4.5));
      }
    },
  );

  test('saved XUN ink follows the current preset in either brightness', () {
    for (final brightness in Brightness.values) {
      expect(
        XunTheme.scheme(brightness: brightness, seedColor: XunTheme.ink),
        XunTheme.scheme(brightness: brightness),
      );
    }
  });

  test('custom accents keep the selected primary', () {
    const seed = Color(0xFF007AFF);
    for (final brightness in Brightness.values) {
      final scheme = XunTheme.scheme(seedColor: seed, brightness: brightness);
      final base = seededColorScheme(
        seedColor: seed,
        brightness: brightness,
        style: ColorStyle.vivid,
      );
      expect(scheme.primary, base.primary);
      expect(scheme.onPrimary, base.onPrimary);
    }
  });

  test(
    'DynamicColor falls back to the default primary color before seeding',
    () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      expect(
        container.read(dynamicColorProvider).accentColor,
        const Color(defaultPrimaryColor),
      );
    },
  );

  test('genColorScheme seeds each brightness from its own dynamic seed', () {
    const lightSeed = Color(0xFF00FF00);
    const darkSeed = Color(0xFF0000FF);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(dynamicColorProvider.notifier)
        .seed(
          lightSeed: lightSeed,
          darkSeed: darkSeed,
          accentColor: const Color(defaultPrimaryColor),
        );

    final style = container.read(themeSettingProvider).colorStyle;

    expect(
      container.read(genColorSchemeProvider(Brightness.light)),
      XunTheme.scheme(
        seedColor: lightSeed,
        brightness: Brightness.light,
        style: style,
      ),
    );
    expect(
      container.read(genColorSchemeProvider(Brightness.dark)),
      XunTheme.scheme(
        seedColor: darkSeed,
        brightness: Brightness.dark,
        style: style,
      ),
    );
  });

  test('pure black darkens only the dark scheme and keeps surface order', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final light = container.read(genColorSchemeProvider(Brightness.light));
    container
        .read(themeSettingProvider.notifier)
        .update((state) => state.copyWith(pureBlack: true));

    expect(container.read(genColorSchemeProvider(Brightness.light)), light);

    final dark = container.read(genColorSchemeProvider(Brightness.dark));
    final tones = [
      dark.surfaceContainerLowest,
      dark.surface,
      dark.surfaceContainerLow,
      dark.surfaceContainer,
      dark.surfaceContainerHigh,
      dark.surfaceContainerHighest,
    ].map((color) => Hct.fromInt(color.toARGB32()).tone).toList();

    expect(dark.surface, Colors.black);
    expect(tones, orderedEquals([...tones]..sort()));
    expect(tones[2], greaterThan(tones[1]));
  });

  test('genColorScheme falls back to the accent color without a seed', () {
    const accent = Color(0xFFFF0000);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(dynamicColorProvider.notifier)
        .seed(lightSeed: null, darkSeed: null, accentColor: accent);

    expect(
      container.read(genColorSchemeProvider(Brightness.light)),
      XunTheme.scheme(
        seedColor: accent,
        brightness: Brightness.light,
        style: container.read(themeSettingProvider).colorStyle,
      ),
    );
  });
}
