import 'package:material_ui/material_ui.dart';

import '../../tokens/app_spacing.dart';

/// Empty space between widgets, sized from [AppSpacing].
///
/// Use instead of a hand-written `SizedBox`:
/// ```dart
/// Column(children: [title, const AppGap.md(), body]);
/// Row(children: [icon, const AppGap.sm(axis: Axis.horizontal), label]);
/// ```
class AppGap extends StatelessWidget {
  const AppGap.xxs({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.xxs;
  const AppGap.xs({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.xs;
  const AppGap.sm({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.sm;
  const AppGap.md({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.md;
  const AppGap.lg({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.lg;
  const AppGap.xl({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.xl;
  const AppGap.xxl({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.xxl;
  const AppGap.xxxl({super.key, this.axis = Axis.vertical})
    : _size = AppSpacing.xxxl;

  /// [Axis.vertical] for a Column, [Axis.horizontal] for a Row.
  final Axis axis;

  final double _size;

  @override
  Widget build(BuildContext context) {
    return axis == Axis.vertical
        ? SizedBox(height: _size)
        : SizedBox(width: _size);
  }
}
