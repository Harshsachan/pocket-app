import 'package:material_ui/material_ui.dart';

import '../../tokens/app_spacing.dart';

/// A thin line separating content. Colour and thickness come from the
/// divider theme.
///
/// - `AppDivider()`: horizontal, e.g. between list rows.
/// - `AppDivider.vertical()`: vertical, inside a `Row`. The row needs a
///   bounded height, e.g. wrap it in `IntrinsicHeight`.
class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.indent = AppSpacing.none})
    : _axis = Axis.horizontal;

  const AppDivider.vertical({super.key, this.indent = AppSpacing.none})
    : _axis = Axis.vertical;

  /// Empty space before the line starts (left for horizontal, top for
  /// vertical). Use an [AppSpacing] value.
  final double indent;

  final Axis _axis;

  @override
  Widget build(BuildContext context) {
    return _axis == Axis.horizontal
        ? Divider(indent: indent)
        : VerticalDivider(indent: indent);
  }
}
