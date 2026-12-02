import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product_detail.dart';

sealed class ProductDetailState extends Equatable {
  const ProductDetailState();

  @override
  List<Object?> get props => [];
}

final class ProductDetailLoading extends ProductDetailState {
  const ProductDetailLoading();
}

final class ProductDetailFailure extends ProductDetailState {
  const ProductDetailFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

final class ProductDetailSuccess extends ProductDetailState {
  const ProductDetailSuccess(this.product);

  final ProductDetail product;

  @override
  List<Object?> get props => [product];
}
