import 'package:fl_clash/common/common.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => loadAppLocalizations(const Locale('en')));

  test('a Developer build names itself in the window title', () {
    for (final locale in const [Locale('en'), Locale('zh')]) {
      loadAppLocalizations(locale);
      expect(appTitle(developerBuild: true), '$appDisplayName Developer');
    }
  });

  test('the visible name is independent of the protocol name', () {
    expect(appTitle(developerBuild: false), 'FlClash XUN');
    expect(appName, 'FlClash');
  });
}
