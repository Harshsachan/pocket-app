import 'package:equatable/equatable.dart';

/// One product line in the cart.
///
/// Holds its own copy of the product details it shows, so the cart doesn't
/// depend on any other feature.
final class CartItem extends Equatable {
  const CartItem({
    required this.productId,
    required this.title,
    required this.price,
    required this.thumbnailUrl,
    required this.stock,
    this.quantity = 1,
  });

  final int productId;
  final String title;

  /// Unit price in USD.
  final double price;

  final String thumbnailUrl;

  /// The most that can be added.
  final int stock;

  final int quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      productId: productId,
      title: title,
      price: price,
      thumbnailUrl: thumbnailUrl,
      stock: stock,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [
    productId,
    title,
    price,
    thumbnailUrl,
    stock,
    quantity,
  ];
}
