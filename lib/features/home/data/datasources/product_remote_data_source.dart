import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/product_model.dart';

/// Fetches products from the server.
abstract interface class ProductRemoteDataSource {
  /// Throws an `AppException` (or a `TypeError` for malformed products).
  Future<List<ProductModel>> getProducts();
}

final class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  const ProductRemoteDataSourceImpl(this._apiClient);

  static const String _productsKey = 'products';

  final ApiClient _apiClient;

  @override
  Future<List<ProductModel>> getProducts() async {
    final json = await _apiClient.get(ApiEndpoints.products);
    final products = json[_productsKey];
    if (products is! List) throw const ParsingException();

    return products
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
