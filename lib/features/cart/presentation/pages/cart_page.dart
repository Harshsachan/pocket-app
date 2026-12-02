import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/dls/dls.dart';
import '../../../../core/utils/price_formatter.dart';
import '../bloc/cart_cubit.dart';
import '../bloc/cart_state.dart';
import '../widgets/cart_quantity_control.dart';

/// Everything in the cart, each with − and +. Back returns to whichever
/// screen opened the cart.
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.cart),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Text(
                  AppStrings.cartEmpty,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: state.items.length,
            itemBuilder: (context, index) {
              final item = state.items[index];
              final isLast = index == state.items.length - 1;
              return Padding(
                // Keyed by product so removing one row never mixes up others.
                key: ValueKey(item.productId),
                padding: EdgeInsets.only(
                  bottom: isLast ? AppSpacing.none : AppSpacing.md,
                ),
                child: AppProductTile(
                  imageUrl: item.thumbnailUrl,
                  title: item.title,
                  priceText: PriceFormatter.format(item.price),
                  action: CartQuantityControl(item: item),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
