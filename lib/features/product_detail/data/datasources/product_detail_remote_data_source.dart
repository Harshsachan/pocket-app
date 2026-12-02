import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/product_detail.dart';
import '../models/product_detail_model.dart';

abstract interface class ProductDetailRemoteDataSource {
  /// Throws an `AppException`, or a `TypeError`/`FormatException` for
  /// malformed JSON.
  Future<ProductDetail> getProductDetail(int productId);
}

final class ProductDetailRemoteDataSourceImpl
    implements ProductDetailRemoteDataSource {
  const ProductDetailRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<ProductDetail> getProductDetail(int productId) async {
    final json = await _apiClient.get(ApiEndpoints.productById(productId));
    return ProductDetailModel.fromJson(json);
  }
}
