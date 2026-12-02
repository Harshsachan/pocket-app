import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/product_detail.dart';
import '../repositories/product_detail_repository.dart';

/// Loads everything about one product.
final class GetProductDetail
    implements UseCase<ProductDetail, ProductDetailParams> {
  const GetProductDetail(this._repository);

  final ProductDetailRepository _repository;

  @override
  Future<Either<Failure, ProductDetail>> call(ProductDetailParams params) {
    return _repository.getProductDetail(params.productId);
  }
}

final class ProductDetailParams extends Equatable {
  const ProductDetailParams(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}
