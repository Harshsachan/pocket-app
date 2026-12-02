import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

/// Loads the product list shown on Home.
final class GetProducts implements UseCase<List<Product>, NoParams> {
  const GetProducts(this._repository);

  final ProductRepository _repository;

  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) {
    return _repository.getProducts();
  }
}
