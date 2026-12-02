import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/product.dart';

/// Where products come from. The data layer implements this.
abstract interface class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
}
