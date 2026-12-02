import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/search_products.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getProducts, this._searchProducts)
    : super(const HomeLoading());

  final GetProducts _getProducts;
  final SearchProducts _searchProducts;

  bool _isLoading = false;
  Timer? _debounce;

  /// The latest text in the search field, kept even before products load
  /// so it's applied as soon as they arrive.
  String _query = '';

  /// Loads products: loading, then success or failure.
  ///
  /// Ignored while a load is already running (e.g. Retry tapped twice).
  /// Nothing is emitted if the screen closed while the request was running.
  Future<void> loadProducts() async {
    if (_isLoading) return;
    _isLoading = true;
    _debounce?.cancel();
    try {
      emit(const HomeLoading());
      final result = await _getProducts(const NoParams());
      if (isClosed) return;
      emit(
        result.match<HomeState>(
          HomeFailure.new,
          (products) => HomeSuccess(
            products: products,
            search: _searchFor(products, _query),
          ),
        ),
      );
    } finally {
      _isLoading = false;
    }
  }

  /// Called on every keystroke. Searches once typing pauses for
  /// [AppConstants.searchDebounce]; each new keystroke restarts the wait.
  void onSearchChanged(String query) {
    _query = query;
    _debounce?.cancel();

    final current = state;
    if (current is! HomeSuccess) return;

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      emit(current.copyWith(search: const SearchIdle()));
      return;
    }

    emit(current.copyWith(search: SearchInProgress(trimmed)));
    _debounce = Timer(AppConstants.searchDebounce, () {
      final latest = state;
      if (isClosed || latest is! HomeSuccess) return;
      emit(latest.copyWith(search: _searchFor(latest.products, trimmed)));
    });
  }

  ProductSearch _searchFor(List<Product> products, String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const SearchIdle();
    return SearchCompleted(
      query: trimmed,
      results: _searchProducts(products, trimmed),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
