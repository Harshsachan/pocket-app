import 'package:material_ui/material_ui.dart';

import '../tokens/app_palette.dart';

/// Semantic colours for the app, exposed as a [ThemeExtension].
///
/// UI code reads these through `context.colors`, never from [AppPalette].
/// Each colour describes its purpose, not its hue, so the [light] and
/// [dark] sets can map the same name to different palette values.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.border,
    required this.divider,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.info,
    required this.infoContainer,
    required this.price,
    required this.discount,
    required this.rating,
    required this.disabled,
    required this.scrim,
    required this.shadow,
  });

  // Brand.
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;

  // Surfaces.
  final Color background;
  final Color surface;
  final Color surfaceVariant;

  // Text.
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;

  // Lines.
  final Color border;
  final Color divider;

  // Status.
  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color info;
  final Color infoContainer;

  // E-commerce.
  final Color price;
  final Color discount;
  final Color rating;

  // Misc.
  final Color disabled;
  final Color scrim;
  final Color shadow;

  static const AppColors light = AppColors(
    primary: AppPalette.brand600,
    onPrimary: AppPalette.neutral0,
    primaryContainer: AppPalette.brand100,
    onPrimaryContainer: AppPalette.brand900,
    background: AppPalette.neutral50,
    surface: AppPalette.neutral0,
    surfaceVariant: AppPalette.neutral100,
    textPrimary: AppPalette.neutral900,
    textSecondary: AppPalette.neutral500,
    textDisabled: AppPalette.neutral400,
    border: AppPalette.neutral300,
    divider: AppPalette.neutral200,
    success: AppPalette.success600,
    successContainer: AppPalette.success50,
    warning: AppPalette.warning600,
    warningContainer: AppPalette.warning50,
    error: AppPalette.error600,
    onError: AppPalette.neutral0,
    errorContainer: AppPalette.error50,
    info: AppPalette.info600,
    infoContainer: AppPalette.info50,
    price: AppPalette.neutral900,
    discount: AppPalette.error600,
    rating: AppPalette.warning400,
    disabled: AppPalette.neutral200,
    scrim: AppPalette.scrimLight,
    shadow: AppPalette.neutral1000,
  );

  static const AppColors dark = AppColors(
    primary: AppPalette.brand400,
    onPrimary: AppPalette.neutral900,
    primaryContainer: AppPalette.brand800,
    onPrimaryContainer: AppPalette.brand100,
    background: AppPalette.neutral950,
    surface: AppPalette.neutral900,
    surfaceVariant: AppPalette.neutral800,
    textPrimary: AppPalette.neutral50,
    textSecondary: AppPalette.neutral400,
    textDisabled: AppPalette.neutral600,
    border: AppPalette.neutral700,
    divider: AppPalette.neutral800,
    success: AppPalette.success500,
    successContainer: AppPalette.success900,
    warning: AppPalette.warning500,
    warningContainer: AppPalette.warning900,
    error: AppPalette.error500,
    onError: AppPalette.neutral0,
    errorContainer: AppPalette.error900,
    info: AppPalette.info500,
    infoContainer: AppPalette.info900,
    price: AppPalette.neutral50,
    discount: AppPalette.error500,
    rating: AppPalette.warning400,
    disabled: AppPalette.neutral800,
    scrim: AppPalette.scrimDark,
    shadow: AppPalette.neutral1000,
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? border,
    Color? divider,
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? info,
    Color? infoContainer,
    Color? price,
    Color? discount,
    Color? rating,
    Color? disabled,
    Color? scrim,
    Color? shadow,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      rating: rating ?? this.rating,
      disabled: disabled ?? this.disabled,
      scrim: scrim ?? this.scrim,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      onPrimaryContainer: Color.lerp(
        onPrimaryContainer,
        other.onPrimaryContainer,
        t,
      )!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      price: Color.lerp(price, other.price, t)!,
      discount: Color.lerp(discount, other.discount, t)!,
      rating: Color.lerp(rating, other.rating, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}
