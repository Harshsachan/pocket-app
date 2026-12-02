import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/theme_context_x.dart';
import '../../tokens/app_sizes.dart';
import 'app_gap.dart';
import 'app_loader.dart';

/// Height options for [AppButton].
enum AppButtonSize {
  sm(AppSizes.buttonHeightSm),
  md(AppSizes.buttonHeightMd),
  lg(AppSizes.buttonHeightLg);

  const AppButtonSize(this.height);

  final double height;
}

enum _AppButtonVariant { primary, secondary, outline, text }

/// The app's text button, in four variants:
///
/// - [AppButton.primary]: main call to action (filled, brand colour).
/// - [AppButton.secondary]: supporting action (filled, light brand tint).
/// - [AppButton.outline]: lower-emphasis action with a border.
/// - [AppButton.text]: lowest emphasis, text only.
///
/// The button is disabled when [onPressed] is null. While [isLoading] is
/// true it shows a spinner, keeps its size, and ignores taps.
class AppButton extends StatelessWidget {
  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = AppButtonSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
  }) : _variant = _AppButtonVariant.primary;

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = AppButtonSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
  }) : _variant = _AppButtonVariant.secondary;

  const AppButton.outline({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = AppButtonSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
  }) : _variant = _AppButtonVariant.outline;

  const AppButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = AppButtonSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
  }) : _variant = _AppButtonVariant.text;

  final String label;
  final VoidCallback? onPressed;
  final AppButtonSize size;

  /// Optional icon shown before the label.
  final IconData? icon;

  final bool isLoading;

  /// When true, the button fills the available width.
  final bool isExpanded;

  final _AppButtonVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = _style(colors);
    final child = _content(colors);

    final button = switch (_variant) {
      _AppButtonVariant.primary || _AppButtonVariant.secondary => FilledButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      _AppButtonVariant.outline => OutlinedButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      _AppButtonVariant.text => TextButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
    };

    final guarded = IgnorePointer(ignoring: isLoading, child: button);

    return isExpanded
        ? SizedBox(width: double.infinity, child: guarded)
        : guarded;
  }

  /// Size comes from [size]; colours come from the theme, except for the
  /// secondary variant, which swaps the fill to the light brand tint.
  ButtonStyle _style(AppColors colors) {
    final base = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(
        Size(AppSizes.buttonMinWidth, size.height),
      ),
    );
    if (_variant != _AppButtonVariant.secondary) return base;

    return base.copyWith(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? colors.disabled
            : colors.primaryContainer,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? colors.textDisabled
            : colors.onPrimaryContainer,
      ),
    );
  }

  Widget _content(AppColors colors) {
    final label = Text(
      this.label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );

    final content = icon == null
        ? label
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: AppSizes.iconSm),
              const AppGap.sm(axis: Axis.horizontal),
              Flexible(child: label),
            ],
          );

    // Keep the label laid out (invisibly) while loading so the button
    // doesn't change width, and so screen readers still announce it.
    return Stack(
      alignment: Alignment.center,
      children: [
        Visibility(
          visible: !isLoading,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          maintainSemantics: true,
          child: content,
        ),
        if (isLoading)
          AppLoader(size: AppSizes.iconSm, color: _foreground(colors)),
      ],
    );
  }

  Color _foreground(AppColors colors) {
    return switch (_variant) {
      _AppButtonVariant.primary => colors.onPrimary,
      _AppButtonVariant.secondary => colors.onPrimaryContainer,
      _AppButtonVariant.outline || _AppButtonVariant.text => colors.primary,
    };
  }
}
