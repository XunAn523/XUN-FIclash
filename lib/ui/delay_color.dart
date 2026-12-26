import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'xun_theme.dart';

extension DelayColorScheme on ColorScheme {
  Color? delayColor(int? delay) {
    if (delay == null) return null;
    if (delay < 0) return error;
    if (delay < 600) return linkStatus;
    return warning;
  }
}
