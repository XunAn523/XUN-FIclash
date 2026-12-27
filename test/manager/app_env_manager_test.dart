import 'package:fl_clash/manager/app_manager.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    globalState.appEnv = 'stable';
  });

  void usePreviewChannel() {
    globalState.appEnv = 'pre';
    addTearDown(() => globalState.appEnv = 'stable');
  }

  Future<void> pump(WidgetTester tester, {required bool developerBuild}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [isDeveloperBuildProvider.overrideWithValue(developerBuild)],
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: AppEnvManager(child: SizedBox(key: Key('child'))),
        ),
      ),
    );
  }

  testWidgets('a stable build carries no banner', (tester) async {
    await pump(tester, developerBuild: false);

    expect(find.byKey(const Key('child')), findsOneWidget);
    expect(find.byType(Banner), findsNothing);
  });

  testWidgets('a Developer build leaves the top corner clear', (tester) async {
    await pump(tester, developerBuild: true);

    expect(find.byKey(const Key('child')), findsOneWidget);
    expect(find.byType(Banner), findsNothing);
  });

  testWidgets('a Developer build also hides the channel banner', (
    tester,
  ) async {
    usePreviewChannel();
    await pump(tester, developerBuild: true);

    expect(find.byKey(const Key('child')), findsOneWidget);
    expect(find.byType(Banner), findsNothing);
  });

  testWidgets('a regular preview build keeps its banner', (tester) async {
    usePreviewChannel();
    await pump(tester, developerBuild: false);

    expect(tester.widget<Banner>(find.byType(Banner)).message, 'DEBUG');
  });
}
