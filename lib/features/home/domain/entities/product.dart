import 'package:equatable/equatable.dart';

/// A product as the app uses it. Holds only what the screens need.
final class Product extends Equatable {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnailUrl,
    required this.stock,
  });

  final int id;
  final String title;
  final String description;

  /// Price in USD.
  final double price;

  final String thumbnailUrl;

  /// How many are available; the cart can't hold more than this.
  final int stock;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    price,
    thumbnailUrl,
    stock,
  ];
}
