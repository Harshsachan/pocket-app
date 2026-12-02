import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/dls/dls.dart';
import '../../../../core/error/failure_message.dart';
import '../../../../core/navigation/app_routes.dart';
import '../../../../core/navigation/navigation_cubit.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../../cart/presentation/widgets/cart_quantity_control.dart';
import '../../domain/entities/product.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';

/// The first screen: cart icon, search bar and the product list.
///
/// Creates its [HomeCubit] and starts loading; `BlocProvider` closes the
/// cubit (and its search timer) when the screen goes away.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => getIt<HomeCubit>()..loadProducts(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(
        title: AppStrings.appName,
        actions: [
          AppIconButton(
            icon: Icons.shopping_cart_outlined,
            semanticLabel: AppStrings.openCart,
            onPressed: () =>
                context.read<NavigationCubit>().push(const CartRoute()),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.none,
            ),
            child: AppTextField(
              hint: AppStrings.searchProductsHint,
              prefixIcon: Icons.search,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.search,
              onChanged: context.read<HomeCubit>().onSearchChanged,
            ),
          ),
          Expanded(
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) => switch (state) {
                HomeLoading() => const Center(
                  child: AppLoader(semanticLabel: AppStrings.loadingProducts),
                ),
                HomeFailure(:final failure) => _HomeError(
                  message: failure.message,
                ),
                HomeSuccess(search: SearchInProgress()) => const Center(
                  child: AppLoader(semanticLabel: AppStrings.searchingProducts),
                ),
                HomeSuccess(
                  search: SearchCompleted(:final query, :final results),
                )
                    when results.isEmpty =>
                  _HomeMessage(text: AppStrings.noProductsMatch(query)),
                HomeSuccess(search: SearchCompleted(:final results)) =>
                  _ProductList(products: results),
                HomeSuccess(:final products) when products.isEmpty =>
                  const _HomeMessage(text: AppStrings.noProductsFound),
                HomeSuccess(:final products) => _ProductList(
                  products: products,
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductList extends StatelessWidget {
  const _ProductList({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        final isLast = index == products.length - 1;
        return Padding(
          key: ValueKey(product.id),
          padding: EdgeInsets.only(
            bottom: isLast ? AppSpacing.none : AppSpacing.md,
          ),
          child: AppProductTile(
            imageUrl: product.thumbnailUrl,
            title: product.title,
            description: product.description,
            priceText: PriceFormatter.format(product.price),
            onTap: () => context.read<NavigationCubit>().push(
              ProductDetailRoute(product.id),
            ),
            action: CartQuantityControl(item: _toCartItem(product)),
          ),
        );
      },
    );
  }

  static CartItem _toCartItem(Product product) {
    return CartItem(
      productId: product.id,
      title: product.title,
      price: product.price,
      thumbnailUrl: product.thumbnailUrl,
      stock: product.stock,
    );
  }
}

class _HomeError extends StatelessWidget {
  const _HomeError({required this.message});

  final String message;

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
              onPressed: () => context.read<HomeCubit>().loadProducts(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeMessage extends StatelessWidget {
  const _HomeMessage({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Text(
          text,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
