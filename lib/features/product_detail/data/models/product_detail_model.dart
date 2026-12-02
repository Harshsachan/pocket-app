import '../../domain/entities/product_detail.dart';

/// Maps the API's product JSON to [ProductDetail].
///
/// Throws a `TypeError`/`FormatException` for missing or malformed fields;
/// the repository turns that into a `ParsingFailure`. `brand` is optional
/// because some products don't have one. Reviewer emails are not read.
abstract final class ProductDetailModel {
  static ProductDetail fromJson(Map<String, dynamic> json) {
    final dimensions = json[_dimensions] as Map<String, dynamic>;
    final meta = json[_meta] as Map<String, dynamic>;

    return ProductDetail(
      id: json[_id] as int,
      title: json[_title] as String,
      description: json[_description] as String,
      category: json[_category] as String,
      price: _double(json[_price]),
      discountPercentage: _double(json[_discountPercentage]),
      rating: _double(json[_rating]),
      stock: json[_stock] as int,
      tags: _strings(json[_tags]),
      brand: json[_brand] as String?,
      sku: json[_sku] as String,
      weight: _double(json[_weight]),
      dimensions: ProductDimensions(
        width: _double(dimensions[_width]),
        height: _double(dimensions[_height]),
        depth: _double(dimensions[_depth]),
      ),
      warrantyInformation: json[_warranty] as String,
      shippingInformation: json[_shipping] as String,
      availabilityStatus: json[_availability] as String,
      reviews: (json[_reviews] as List)
          .map((review) => _review(review as Map<String, dynamic>))
          .toList(),
      returnPolicy: json[_returnPolicy] as String,
      minimumOrderQuantity: json[_minimumOrder] as int,
      meta: ProductMeta(
        createdAt: DateTime.parse(meta[_createdAt] as String),
        updatedAt: DateTime.parse(meta[_updatedAt] as String),
        barcode: meta[_barcode] as String,
        qrCodeUrl: meta[_qrCode] as String,
      ),
      images: _strings(json[_images]),
      thumbnailUrl: json[_thumbnail] as String,
    );
  }

  static ProductReview _review(Map<String, dynamic> json) {
    return ProductReview(
      rating: json[_rating] as int,
      comment: json[_comment] as String,
      date: DateTime.parse(json[_date] as String),
      reviewerName: json[_reviewerName] as String,
    );
  }

  static double _double(Object? value) => (value as num).toDouble();

  static List<String> _strings(Object? value) =>
      (value as List).map((item) => item as String).toList();

  static const String _id = 'id';
  static const String _title = 'title';
  static const String _description = 'description';
  static const String _category = 'category';
  static const String _price = 'price';
  static const String _discountPercentage = 'discountPercentage';
  static const String _rating = 'rating';
  static const String _stock = 'stock';
  static const String _tags = 'tags';
  static const String _brand = 'brand';
  static const String _sku = 'sku';
  static const String _weight = 'weight';
  static const String _dimensions = 'dimensions';
  static const String _width = 'width';
  static const String _height = 'height';
  static const String _depth = 'depth';
  static const String _warranty = 'warrantyInformation';
  static const String _shipping = 'shippingInformation';
  static const String _availability = 'availabilityStatus';
  static const String _reviews = 'reviews';
  static const String _comment = 'comment';
  static const String _date = 'date';
  static const String _reviewerName = 'reviewerName';
  static const String _returnPolicy = 'returnPolicy';
  static const String _minimumOrder = 'minimumOrderQuantity';
  static const String _meta = 'meta';
  static const String _createdAt = 'createdAt';
  static const String _updatedAt = 'updatedAt';
  static const String _barcode = 'barcode';
  static const String _qrCode = 'qrCode';
  static const String _images = 'images';
  static const String _thumbnail = 'thumbnail';
}
