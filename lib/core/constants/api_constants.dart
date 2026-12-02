/// Server configuration shared by the whole app.
abstract final class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com/';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}

/// Every API path the app calls, relative to [ApiConstants.baseUrl].
abstract final class ApiEndpoints {
  static const String products = 'products';

  static String productById(int id) => '$products/$id';
}
