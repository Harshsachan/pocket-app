import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_product_detail.dart';
import 'product_detail_state.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit(this._getProductDetail)
    : super(const ProductDetailLoading());

  final GetProductDetail _getProductDetail;
  bool _isLoading = false;

  /// Loads the product: loading, then success or failure.
  ///
  /// Ignored while a load is already running (e.g. Retry tapped twice).
  /// Nothing is emitted if the page closed while the request was running.
  Future<void> load(int productId) async {
    if (_isLoading) return;
    _isLoading = true;
    try {
      emit(const ProductDetailLoading());
      final result = await _getProductDetail(ProductDetailParams(productId));
      if (isClosed) return;
      emit(
        result.match<ProductDetailState>(
          ProductDetailFailure.new,
          ProductDetailSuccess.new,
        ),
      );
    } finally {
      _isLoading = false;
    }
  }
}
