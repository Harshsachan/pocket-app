import '../../domain/entities/product.dart';

/// A product as the API sends it.
///
/// [ProductModel.fromJson] throws a `TypeError` when a field is missing or
/// has the wrong type; the repository turns that into a `ParsingFailure`.
final class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnailUrl,
    required this.stock,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json[_idKey] as int,
      title: json[_titleKey] as String,
      description: json[_descriptionKey] as String,
      // The API may send a whole number (10) or a decimal (9.99).
      price: (json[_priceKey] as num).toDouble(),
      thumbnailUrl: json[_thumbnailKey] as String,
      stock: json[_stockKey] as int,
    );
  }

  static const String _idKey = 'id';
  static const String _titleKey = 'title';
  static const String _descriptionKey = 'description';
  static const String _priceKey = 'price';
  static const String _thumbnailKey = 'thumbnail';
  static const String _stockKey = 'stock';

  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnailUrl;
  final int stock;

  Product toEntity() {
    return Product(
      id: id,
      title: title,
      description: description,
      price: price,
      thumbnailUrl: thumbnailUrl,
      stock: stock,
    );
  }
}
