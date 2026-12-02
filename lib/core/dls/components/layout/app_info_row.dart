import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_spacing.dart';
import '../basics/app_gap.dart';

/// A "label: value" row, e.g. "Brand  Essence".
class AppInfoRow extends StatelessWidget {
  const AppInfoRow({super.key, required this.label, required this.value});

  static const int _labelFlex = 2;
  static const int _valueFlex = 3;

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: _labelFlex,
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
          const AppGap.md(axis: Axis.horizontal),
          Expanded(
            flex: _valueFlex,
            child: Text(value, style: textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
