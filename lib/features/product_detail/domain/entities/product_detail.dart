import 'package:equatable/equatable.dart';

/// Everything the API returns about one product (except reviewer emails,
/// which the app deliberately doesn't keep).
final class ProductDetail extends Equatable {
  ProductDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required List<String> tags,
    required this.brand,
    required this.sku,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required List<ProductReview> reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
    required List<String> images,
    required this.thumbnailUrl,
  }) : tags = List.unmodifiable(tags),
       reviews = List.unmodifiable(reviews),
       images = List.unmodifiable(images);

  final int id;
  final String title;
  final String description;
  final String category;

  /// Price in USD.
  final double price;

  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;

  /// Not every product has a brand.
  final String? brand;

  final String sku;
  final double weight;
  final ProductDimensions dimensions;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;
  final List<ProductReview> reviews;
  final String returnPolicy;
  final int minimumOrderQuantity;
  final ProductMeta meta;
  final List<String> images;
  final String thumbnailUrl;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    category,
    price,
    discountPercentage,
    rating,
    stock,
    tags,
    brand,
    sku,
    weight,
    dimensions,
    warrantyInformation,
    shippingInformation,
    availabilityStatus,
    reviews,
    returnPolicy,
    minimumOrderQuantity,
    meta,
    images,
    thumbnailUrl,
  ];
}

final class ProductDimensions extends Equatable {
  const ProductDimensions({
    required this.width,
    required this.height,
    required this.depth,
  });

  final double width;
  final double height;
  final double depth;

  @override
  List<Object?> get props => [width, height, depth];
}

final class ProductReview extends Equatable {
  const ProductReview({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
  });

  final int rating;
  final String comment;
  final DateTime date;
  final String reviewerName;

  @override
  List<Object?> get props => [rating, comment, date, reviewerName];
}

final class ProductMeta extends Equatable {
  const ProductMeta({
    required this.createdAt,
    required this.updatedAt,
    required this.barcode,
    required this.qrCodeUrl,
  });

  final DateTime createdAt;
  final DateTime updatedAt;
  final String barcode;
  final String qrCodeUrl;

  @override
  List<Object?> get props => [createdAt, updatedAt, barcode, qrCodeUrl];
}
