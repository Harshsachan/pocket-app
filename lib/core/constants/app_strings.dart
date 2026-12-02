/// Every piece of user-facing text in the app.
abstract final class AppStrings {
  static const String appName = 'Pocket';

  // Home.
  static const String searchProductsHint = 'Search products';
  static const String loadingProducts = 'Loading products';
  static const String searchingProducts = 'Searching products';
  static const String noProductsFound = 'No products found';
  static String noProductsMatch(String query) => 'No products match "$query"';

  // Cart.
  static const String cart = 'Cart';
  static const String openCart = 'Open cart';
  static const String cartEmpty = 'Your cart is empty';
  static const String addToCart = 'Add to cart';
  static const String increaseQuantity = 'Increase quantity';
  static const String decreaseQuantity = 'Decrease quantity';

  // Product detail.
  static const String productDetails = 'Product details';
  static const String loadingProduct = 'Loading product';
  static const String description = 'Description';
  static const String sectionDetails = 'Details';
  static const String sectionShipping = 'Shipping & returns';
  static const String sectionReviews = 'Reviews';
  static const String sectionProductInfo = 'Product info';
  static const String brand = 'Brand';
  static const String category = 'Category';
  static const String rating = 'Rating';
  static const String discount = 'Discount';
  static const String stock = 'In stock';
  static const String availability = 'Availability';
  static const String sku = 'SKU';
  static const String weight = 'Weight';
  static const String dimensions = 'Dimensions (W × H × D)';
  static const String minimumOrder = 'Minimum order';
  static const String tags = 'Tags';
  static const String warranty = 'Warranty';
  static const String shipping = 'Shipping';
  static const String returnPolicy = 'Return policy';
  static const String barcode = 'Barcode';
  static const String qrCode = 'QR code';
  static const String createdAt = 'Added on';
  static const String updatedAt = 'Updated on';
  static const String noReviews = 'No reviews yet';

  static const int _decimals = 1;
  static String outOfFive(num value) =>
      '${value.toStringAsFixed(_decimals)} / 5';
  static String percentOff(double value) =>
      '${value.toStringAsFixed(_decimals)}% off';
  static String dimensionsValue(double width, double height, double depth) =>
      '$width × $height × $depth';
  static String listSeparator(List<String> values) => values.join(', ');

  // Actions.
  static const String retry = 'Retry';

  // Errors.
  static const String errorNetwork =
      'No internet connection. Check your connection and try again.';
  static const String errorServer =
      'Our server is having trouble right now. Please try again.';
  static const String errorGeneric = 'Something went wrong. Please try again.';
}
