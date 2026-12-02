import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_sizes.dart';
import '../../tokens/app_spacing.dart';
import '../basics/app_gap.dart';
import '../basics/app_network_image.dart';
import '../layout/app_card.dart';

/// A product row: image, title, optional description, price and an
/// [action] (usually an `AppCartControl`).
///
/// Takes plain values (not a domain entity) so any feature can reuse it.
/// [priceText] must already be formatted, e.g. "$9.99".
class AppProductTile extends StatelessWidget {
  const AppProductTile({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.priceText,
    required this.action,
    this.description,
    this.onTap,
  });

  static const int _titleMaxLines = 1;
  static const int _descriptionMaxLines = 2;
  static const int _priceMaxLines = 1;

  final String imageUrl;
  final String title;
  final String? description;
  final String priceText;
  final Widget action;

  /// Makes the whole tile tappable, e.g. to open product details.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final description = this.description;

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppBorderRadius.md,
            child: AppNetworkImage(
              url: imageUrl,
              width: AppSizes.productImage,
              height: AppSizes.productImage,
            ),
          ),
          const AppGap.md(axis: Axis.horizontal),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium,
                  maxLines: _titleMaxLines,
                  overflow: TextOverflow.ellipsis,
                ),
                if (description != null) ...[
                  const AppGap.xs(),
                  Text(
                    description,
                    style: textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                    maxLines: _descriptionMaxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const AppGap.sm(),
                // Price and action sit side by side when they fit; on narrow
                // screens or with large accessibility text the action moves
                // under the price instead of overflowing.
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      priceText,
                      style: context.textStyles.priceSmall,
                      maxLines: _priceMaxLines,
                      overflow: TextOverflow.ellipsis,
                    ),
                    action,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
