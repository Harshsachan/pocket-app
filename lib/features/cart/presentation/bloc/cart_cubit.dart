import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';
import 'cart_state.dart';

/// The app-wide cart, shared by Home, Product Detail and Cart.
///
/// Rules:
/// - Adding puts a product in with quantity 1 (only if in stock and not
///   already in the cart).
/// - Quantity never goes above the product's stock.
/// - Decreasing to 0 removes the product.
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState());

  void add(CartItem item) {
    if (item.stock <= 0 || state.quantityOf(item.productId) > 0) return;
    emit(state.copyWith(items: [...state.items, item.copyWith(quantity: 1)]));
  }

  void increment(int productId) {
    emit(
      state.copyWith(
        items: [
          for (final item in state.items)
            if (item.productId == productId && item.quantity < item.stock)
              item.copyWith(quantity: item.quantity + 1)
            else
              item,
        ],
      ),
    );
  }

  void decrement(int productId) {
    emit(
      state.copyWith(
        items: [
          for (final item in state.items)
            if (item.productId != productId)
              item
            else if (item.quantity > 1)
              item.copyWith(quantity: item.quantity - 1),
        ],
      ),
    );
  }
}
