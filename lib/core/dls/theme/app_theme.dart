import 'package:material_ui/material_ui.dart';

import '../tokens/app_elevation.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// Builds the app's [ThemeData] from DLS tokens.
///
/// Light and dark themes share one builder, so every component theme
/// is defined once and only the [AppColors] set differs.
abstract final class AppTheme {
  /// The theme mode the app runs in. Light only for now;
  /// change this (or move it into a ThemeCubit) to enable dark mode.
  static const ThemeMode mode = ThemeMode.light;

  static ThemeData get light => _build(AppColors.light, Brightness.light);

  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    final colorScheme = _colorScheme(colors, brightness);
    final textTheme = AppTypography.textTheme.apply(
      fontFamily: AppTypography.fontFamily,
      bodyColor: colors.textPrimary,
      displayColor: colors.textPrimary,
    );
    final textStyles = AppTextStyles.from(colors);

    return ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: AppTypography.fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: colors.background,
      disabledColor: colors.textDisabled,
      dividerColor: colors.divider,
      extensions: <ThemeExtension<dynamic>>[colors, textStyles],
      iconTheme: IconThemeData(
        color: colors.textPrimary,
        size: AppSizes.iconMd,
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        elevation: AppElevation.level0,
        scrolledUnderElevation: AppElevation.level1,
        shadowColor: colors.shadow,
        surfaceTintColor: colors.surface,
        centerTitle: false,
        toolbarHeight: AppSizes.appBarHeight,
        titleTextStyle: textTheme.titleLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.disabled,
          disabledForegroundColor: colors.textDisabled,
          elevation: AppElevation.level0,
          minimumSize: const Size(
            AppSizes.buttonMinWidth,
            AppSizes.buttonHeightMd,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.md),
          textStyle: textStyles.button,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.disabled,
          disabledForegroundColor: colors.textDisabled,
          minimumSize: const Size(
            AppSizes.buttonMinWidth,
            AppSizes.buttonHeightMd,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.md),
          textStyle: textStyles.button,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          disabledForegroundColor: colors.textDisabled,
          side: BorderSide(color: colors.border, width: AppSizes.borderThin),
          minimumSize: const Size(
            AppSizes.buttonMinWidth,
            AppSizes.buttonHeightMd,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.md),
          textStyle: textStyles.button,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          disabledForegroundColor: colors.textDisabled,
          minimumSize: const Size(
            AppSizes.buttonMinWidth,
            AppSizes.buttonHeightSm,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.md),
          textStyle: textStyles.button,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        hintStyle: textTheme.bodyLarge?.copyWith(color: colors.textSecondary),
        labelStyle: textTheme.bodyLarge?.copyWith(color: colors.textSecondary),
        errorStyle: textTheme.bodySmall?.copyWith(color: colors.error),
        border: _inputBorder(colors.border, AppSizes.borderThin),
        enabledBorder: _inputBorder(colors.border, AppSizes.borderThin),
        focusedBorder: _inputBorder(colors.primary, AppSizes.borderThick),
        errorBorder: _inputBorder(colors.error, AppSizes.borderThin),
        focusedErrorBorder: _inputBorder(colors.error, AppSizes.borderThick),
        disabledBorder: _inputBorder(colors.divider, AppSizes.borderThin),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        shadowColor: colors.shadow,
        surfaceTintColor: colors.surface,
        elevation: AppElevation.level1,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.lg),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: AppSizes.dividerThickness,
        space: AppSizes.dividerThickness,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceVariant,
        selectedColor: colors.primaryContainer,
        disabledColor: colors.disabled,
        labelStyle: textTheme.labelLarge,
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.pill),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        indicatorColor: colors.primaryContainer,
        surfaceTintColor: colors.surface,
        elevation: AppElevation.level2,
        height: AppSizes.navigationBarHeight,
        labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.textPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: colors.surface),
        actionTextColor: colors.primaryContainer,
        behavior: SnackBarBehavior.floating,
        elevation: AppElevation.level3,
        shape: const RoundedRectangleBorder(borderRadius: AppBorderRadius.md),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        linearTrackColor: colors.primaryContainer,
        circularTrackColor: colors.primaryContainer,
      ),
    );
  }

  static ColorScheme _colorScheme(AppColors colors, Brightness brightness) {
    return ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,
      secondary: colors.primaryContainer,
      onSecondary: colors.onPrimaryContainer,
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      surfaceContainerHighest: colors.surfaceVariant,
      outline: colors.border,
      outlineVariant: colors.divider,
      shadow: colors.shadow,
      scrim: colors.scrim,
    );
  }

  static OutlineInputBorder _inputBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: AppBorderRadius.md,
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
