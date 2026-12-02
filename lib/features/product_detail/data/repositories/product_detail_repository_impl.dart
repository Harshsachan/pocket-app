import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/repository_guard.dart';
import '../../domain/entities/product_detail.dart';
import '../../domain/repositories/product_detail_repository.dart';
import '../datasources/product_detail_remote_data_source.dart';

final class ProductDetailRepositoryImpl implements ProductDetailRepository {
  const ProductDetailRepositoryImpl(this._remoteDataSource);

  final ProductDetailRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, ProductDetail>> getProductDetail(int productId) {
    return guardRepositoryCall(
      () => _remoteDataSource.getProductDetail(productId),
    );
  }
}
