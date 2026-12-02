import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_sizes.dart';

/// Loading indicator.
///
/// - `AppLoader()` is an inline spinner.
/// - `AppLoader.overlay()` covers its parent with a scrim, blocks taps,
///   and shows a centred spinner. Place it inside a `Stack`.
class AppLoader extends StatelessWidget {
  const AppLoader({
    super.key,
    this.size = AppSizes.iconLg,
    this.color,
    this.semanticLabel,
  }) : _isOverlay = false;

  const AppLoader.overlay({
    super.key,
    this.size = AppSizes.iconLg,
    this.color,
    this.semanticLabel,
  }) : _isOverlay = true;

  /// Diameter of the spinner. Defaults to [AppSizes.iconLg].
  final double size;

  /// Spinner colour. Defaults to the theme's primary colour.
  final Color? color;

  /// Read out by screen readers, e.g. "Loading products".
  final String? semanticLabel;

  final bool _isOverlay;

  @override
  Widget build(BuildContext context) {
    final spinner = SizedBox.square(
      dimension: size,
      child: CircularProgressIndicator(
        strokeWidth: AppSizes.progressStrokeWidth,
        color: color ?? context.colors.primary,
        semanticsLabel: semanticLabel,
      ),
    );

    if (!_isOverlay) return spinner;

    return Stack(
      fit: StackFit.expand,
      children: [
        ModalBarrier(color: context.colors.scrim, dismissible: false),
        Center(child: spinner),
      ],
    );
  }
}
