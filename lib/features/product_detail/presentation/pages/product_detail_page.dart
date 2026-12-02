import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/dls/dls.dart';
import '../../../../core/error/failure_message.dart';
import '../../../../core/navigation/app_routes.dart';
import '../../../../core/navigation/navigation_cubit.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../../cart/presentation/widgets/cart_quantity_control.dart';
import '../../domain/entities/product_detail.dart';
import '../bloc/product_detail_cubit.dart';
import '../bloc/product_detail_state.dart';

/// Everything about one product, with the cart control pinned at the bottom.
/// Back returns to the previous screen (Home).
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProductDetailCubit>(
      create: (_) => getIt<ProductDetailCubit>()..load(productId),
      child: _ProductDetailView(productId: productId),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  const _ProductDetailView({required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailCubit, ProductDetailState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppAppBar(
            title: AppStrings.productDetails,
            actions: [
              AppIconButton(
                icon: Icons.shopping_cart_outlined,
                semanticLabel: AppStrings.openCart,
                onPressed: () =>
                    context.read<NavigationCubit>().push(const CartRoute()),
              ),
            ],
          ),
          body: switch (state) {
            ProductDetailLoading() => const Center(
              child: AppLoader(semanticLabel: AppStrings.loadingProduct),
            ),
            ProductDetailFailure(:final failure) => _DetailError(
              message: failure.message,
              onRetry: () => context.read<ProductDetailCubit>().load(productId),
            ),
            ProductDetailSuccess(:final product) => _DetailContent(
              product: product,
            ),
          },
          bottomNavigationBar: switch (state) {
            ProductDetailSuccess(:final product) => SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: CartQuantityControl(
                  item: CartItem(
                    productId: product.id,
                    title: product.title,
                    price: product.price,
                    thumbnailUrl: product.thumbnailUrl,
                    stock: product.stock,
                  ),
                  size: AppButtonSize.md,
                  isExpanded: true,
                ),
              ),
            ),
            _ => null,
          },
        );
      },
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent({required this.product});

  final ProductDetail product;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final textStyles = context.textStyles;
    final brand = product.brand;
    final dimensions = product.dimensions;
    final meta = product.meta;
    final images = product.images.isEmpty
        ? [product.thumbnailUrl]
        : product.images;

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      children: [
        _Gallery(images: images),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.title, style: textTheme.headlineSmall),
              const AppGap.sm(),
              Wrap(
                spacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    PriceFormatter.format(product.price),
                    style: textStyles.price,
                  ),
                  Text(
                    AppStrings.percentOff(product.discountPercentage),
                    style: textStyles.discount,
                  ),
                ],
              ),
              const AppGap.sm(),
              AppInfoRow(
                label: AppStrings.rating,
                value: AppStrings.outOfFive(product.rating),
              ),
              if (brand != null)
                AppInfoRow(label: AppStrings.brand, value: brand),
              AppInfoRow(label: AppStrings.category, value: product.category),
              AppInfoRow(label: AppStrings.stock, value: '${product.stock}'),
              AppInfoRow(
                label: AppStrings.availability,
                value: product.availabilityStatus,
              ),
              if (product.tags.isNotEmpty)
                AppInfoRow(
                  label: AppStrings.tags,
                  value: AppStrings.listSeparator(product.tags),
                ),
              _Section(
                title: AppStrings.description,
                children: [
                  Text(product.description, style: textTheme.bodyMedium),
                ],
              ),
              _Section(
                title: AppStrings.sectionDetails,
                children: [
                  AppInfoRow(label: AppStrings.sku, value: product.sku),
                  AppInfoRow(
                    label: AppStrings.weight,
                    value: '${product.weight}',
                  ),
                  AppInfoRow(
                    label: AppStrings.dimensions,
                    value: AppStrings.dimensionsValue(
                      dimensions.width,
                      dimensions.height,
                      dimensions.depth,
                    ),
                  ),
                  AppInfoRow(
                    label: AppStrings.minimumOrder,
                    value: '${product.minimumOrderQuantity}',
                  ),
                ],
              ),
              _Section(
                title: AppStrings.sectionShipping,
                children: [
                  AppInfoRow(
                    label: AppStrings.warranty,
                    value: product.warrantyInformation,
                  ),
                  AppInfoRow(
                    label: AppStrings.shipping,
                    value: product.shippingInformation,
                  ),
                  AppInfoRow(
                    label: AppStrings.returnPolicy,
                    value: product.returnPolicy,
                  ),
                ],
              ),
              _Section(
                title: AppStrings.sectionReviews,
                children: [
                  if (product.reviews.isEmpty)
                    Text(
                      AppStrings.noReviews,
                      style: textTheme.bodyMedium?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    )
                  else
                    for (final review in product.reviews)
                      _ReviewTile(review: review),
                ],
              ),
              _Section(
                title: AppStrings.sectionProductInfo,
                children: [
                  AppInfoRow(label: AppStrings.barcode, value: meta.barcode),
                  AppInfoRow(
                    label: AppStrings.createdAt,
                    value: DateFormatter.format(meta.createdAt),
                  ),
                  AppInfoRow(
                    label: AppStrings.updatedAt,
                    value: DateFormatter.format(meta.updatedAt),
                  ),
                  const AppGap.sm(),
                  Text(
                    AppStrings.qrCode,
                    style: textTheme.bodyMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const AppGap.sm(),
                  AppNetworkImage(
                    url: meta.qrCodeUrl,
                    width: AppSizes.qrCode,
                    height: AppSizes.qrCode,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Swipe through every product image.
class _Gallery extends StatelessWidget {
  const _Gallery({required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.galleryHeight,
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) => AppNetworkImage(
          url: images[index],
          height: AppSizes.galleryHeight,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppGap.xl(),
        Text(title, style: context.textTheme.titleMedium),
        const AppGap.sm(),
        ...children,
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({required this.review});

  final ProductReview review;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final secondary = context.colors.textSecondary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(review.reviewerName, style: textTheme.titleSmall),
              ),
              Text(
                AppStrings.outOfFive(review.rating),
                style: textTheme.bodySmall,
              ),
            ],
          ),
          Text(
            DateFormatter.format(review.date),
            style: textTheme.bodySmall?.copyWith(color: secondary),
          ),
          const AppGap.xs(),
          Text(review.comment, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _DetailError extends StatelessWidget {
  const _DetailError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              style: context.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const AppGap.lg(),
            AppButton.primary(
              label: AppStrings.retry,
              icon: Icons.refresh,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
