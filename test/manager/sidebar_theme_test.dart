import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/manager/app_manager.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

import '../helpers/glyph_finders.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('the sidebar switches themes in both widths', (tester) async {
    final container = ProviderContainer(
      overrides: [
        navigationStateProvider.overrideWithValue(
          NavigationState(
            pageLabel: PageLabel.dashboard,
            navigationItems: [
              NavigationItem(
                glyph: AppGlyphs.dashboard,
                label: PageLabel.dashboard,
                builder: (_) => const SizedBox.shrink(),
              ),
            ],
            viewMode: ViewMode.desktop,
            locale: null,
            currentIndex: 0,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(systemBrightnessProvider.notifier).value = Brightness.light;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          includeNavigatorKey: false,
          child: AppSidebarContainer(child: SizedBox.expand()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final settings = container.read(themeSettingProvider);
    expect(settings.themeMode, ThemeMode.system);
    expect(find.byGlyph(AppGlyphs.moon), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(
      container.read(themeSettingProvider),
      settings.copyWith(themeMode: ThemeMode.dark),
    );

    await tester.tap(find.byTooltip('Collapse'));
    await tester.pumpAndSettle();
    expect(find.byGlyph(AppGlyphs.sun), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to light mode'));
    await tester.pumpAndSettle();
    expect(
      container.read(themeSettingProvider),
      settings.copyWith(themeMode: ThemeMode.light),
    );
    expect(find.byGlyph(AppGlyphs.moon), findsOneWidget);
  });
}
