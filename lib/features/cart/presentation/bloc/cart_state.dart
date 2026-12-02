import 'package:equatable/equatable.dart';

import '../../domain/entities/cart_item.dart';

/// The cart's contents, in the order items were added. Immutable.
final class CartState extends Equatable {
  CartState({List<CartItem> items = const []})
    : items = List.unmodifiable(items);

  final List<CartItem> items;

  bool get isEmpty => items.isEmpty;

  /// 0 when the product isn't in the cart.
  int quantityOf(int productId) {
    for (final item in items) {
      if (item.productId == productId) return item.quantity;
    }
    return 0;
  }

  CartState copyWith({List<CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
