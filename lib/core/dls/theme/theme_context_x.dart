import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Shortcuts for reading DLS values from the current theme.
///
/// ```dart
/// Text('Hi', style: context.textTheme.bodyLarge);
/// Container(color: context.colors.surface);
/// ```
extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  AppColors get colors => theme.extension<AppColors>()!;

  AppTextStyles get textStyles => theme.extension<AppTextStyles>()!;
}
