import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/dls/dls.dart';
import '../../domain/entities/cart_item.dart';
import '../bloc/cart_cubit.dart';

/// Connects [AppCartControl] to the app-wide [CartCubit] for one product.
///
/// Used on Home, Product Detail and Cart so they all behave the same and
/// stay in sync. Rebuilds only when this product's quantity changes.
class CartQuantityControl extends StatelessWidget {
  const CartQuantityControl({
    super.key,
    required this.item,
    this.size = AppButtonSize.sm,
    this.isExpanded = false,
  });

  /// The product to control. Its `quantity` is ignored; the cart's is used.
  final CartItem item;
  final AppButtonSize size;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final quantity = context.select<CartCubit, int>(
      (cart) => cart.state.quantityOf(item.productId),
    );
    final cart = context.read<CartCubit>();

    return AppCartControl(
      quantity: quantity,
      addLabel: AppStrings.addToCart,
      increaseLabel: AppStrings.increaseQuantity,
      decreaseLabel: AppStrings.decreaseQuantity,
      onAdd: item.stock > 0 ? () => cart.add(item) : null,
      onIncrement: quantity < item.stock
          ? () => cart.increment(item.productId)
          : null,
      onDecrement: () => cart.decrement(item.productId),
      size: size,
      isExpanded: isExpanded,
    );
  }
}
