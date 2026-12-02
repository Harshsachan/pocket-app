import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_sizes.dart';

/// An icon-only button.
///
/// - `AppIconButton(...)`: plain icon, e.g. in an app bar.
/// - `AppIconButton.filled(...)`: icon on a light brand-tinted circle.
///
/// [semanticLabel] is required because an icon alone tells a screen
/// reader nothing. It also shows as a tooltip on long-press.
/// The tap target is always at least [AppSizes.minTouchTarget].
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.iconSize = AppSizes.iconMd,
  }) : _isFilled = false;

  const AppIconButton.filled({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.iconSize = AppSizes.iconMd,
  }) : _isFilled = true;

  final IconData icon;

  /// Disabled when null.
  final VoidCallback? onPressed;

  final String semanticLabel;
  final double iconSize;

  final bool _isFilled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final style = _isFilled
        ? IconButton.styleFrom(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            disabledBackgroundColor: colors.disabled,
            disabledForegroundColor: colors.textDisabled,
            minimumSize: const Size.square(AppSizes.minTouchTarget),
          )
        : IconButton.styleFrom(
            foregroundColor: colors.textPrimary,
            disabledForegroundColor: colors.textDisabled,
            minimumSize: const Size.square(AppSizes.minTouchTarget),
          );

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      iconSize: iconSize,
      tooltip: semanticLabel,
      style: style,
    );
  }
}
