import 'package:material_ui/material_ui.dart';

import '../tokens/app_typography.dart';
import 'app_colors.dart';

/// App-specific text styles that the Material [TextTheme] doesn't cover,
/// exposed as a [ThemeExtension].
///
/// UI code reads these through `context.textStyles`.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.price,
    required this.priceSmall,
    required this.priceStrikethrough,
    required this.discount,
    required this.badge,
    required this.button,
  });

  /// Builds the styles from a set of semantic [AppColors].
  factory AppTextStyles.from(AppColors colors) {
    return AppTextStyles(
      price: AppTypography.titleLarge.copyWith(
        fontWeight: AppTypography.bold,
        color: colors.price,
      ),
      priceSmall: AppTypography.titleMedium.copyWith(
        fontWeight: AppTypography.bold,
        color: colors.price,
      ),
      priceStrikethrough: AppTypography.bodyMedium.copyWith(
        color: colors.textSecondary,
        decoration: TextDecoration.lineThrough,
        decorationColor: colors.textSecondary,
      ),
      discount: AppTypography.labelLarge.copyWith(
        fontWeight: AppTypography.semiBold,
        color: colors.discount,
      ),
      badge: AppTypography.labelSmall.copyWith(
        fontWeight: AppTypography.bold,
        color: colors.onPrimary,
      ),
      button: AppTypography.labelLarge.copyWith(
        fontWeight: AppTypography.semiBold,
      ),
    );
  }

  /// Current selling price, e.g. on product details.
  final TextStyle price;

  /// Selling price in compact places, e.g. product cards and cart rows.
  final TextStyle priceSmall;

  /// Original price shown crossed out next to a discounted price.
  final TextStyle priceStrikethrough;

  /// Discount label, e.g. "20% off".
  final TextStyle discount;

  /// Text inside small badges, e.g. a cart item count.
  final TextStyle badge;

  /// Button labels. Colour comes from the button's own theme.
  final TextStyle button;

  @override
  AppTextStyles copyWith({
    TextStyle? price,
    TextStyle? priceSmall,
    TextStyle? priceStrikethrough,
    TextStyle? discount,
    TextStyle? badge,
    TextStyle? button,
  }) {
    return AppTextStyles(
      price: price ?? this.price,
      priceSmall: priceSmall ?? this.priceSmall,
      priceStrikethrough: priceStrikethrough ?? this.priceStrikethrough,
      discount: discount ?? this.discount,
      badge: badge ?? this.badge,
      button: button ?? this.button,
    );
  }

  @override
  AppTextStyles lerp(covariant ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      price: TextStyle.lerp(price, other.price, t)!,
      priceSmall: TextStyle.lerp(priceSmall, other.priceSmall, t)!,
      priceStrikethrough: TextStyle.lerp(
        priceStrikethrough,
        other.priceStrikethrough,
        t,
      )!,
      discount: TextStyle.lerp(discount, other.discount, t)!,
      badge: TextStyle.lerp(badge, other.badge, t)!,
      button: TextStyle.lerp(button, other.button, t)!,
    );
  }
}
