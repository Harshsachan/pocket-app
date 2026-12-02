import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_spacing.dart';
import '../basics/app_button.dart';
import '../basics/app_icon_button.dart';

/// Add-to-cart control used on every screen.
///
/// - [quantity] is 0: an "Add to cart" button.
/// - [quantity] is 1 or more: − [quantity] +.
///
/// Pass null for [onAdd] to disable adding (e.g. out of stock) and null for
/// [onIncrement] to disable + (e.g. stock limit reached).
class AppCartControl extends StatelessWidget {
  const AppCartControl({
    super.key,
    required this.quantity,
    required this.addLabel,
    required this.increaseLabel,
    required this.decreaseLabel,
    required this.onAdd,
    required this.onIncrement,
    required this.onDecrement,
    this.size = AppButtonSize.sm,
    this.isExpanded = false,
  });

  final int quantity;
  final String addLabel;

  /// Screen-reader labels for + and −.
  final String increaseLabel;
  final String decreaseLabel;

  final VoidCallback? onAdd;
  final VoidCallback? onIncrement;
  final VoidCallback onDecrement;
  final AppButtonSize size;

  /// When true, fills the available width (e.g. a bottom bar).
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    if (quantity <= 0) {
      return AppButton.primary(
        label: addLabel,
        onPressed: onAdd,
        size: size,
        isExpanded: isExpanded,
      );
    }

    return Row(
      mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: isExpanded
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.start,
      children: [
        AppIconButton.filled(
          icon: Icons.remove,
          onPressed: onDecrement,
          semanticLabel: decreaseLabel,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Text('$quantity', style: context.textTheme.titleMedium),
        ),
        AppIconButton.filled(
          icon: Icons.add,
          onPressed: onIncrement,
          semanticLabel: increaseLabel,
        ),
      ],
    );
  }
}
