import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/product_detail.dart';

abstract interface class ProductDetailRepository {
  Future<Either<Failure, ProductDetail>> getProductDetail(int productId);
}
