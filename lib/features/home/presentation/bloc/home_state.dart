import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';

/// What the Home screen shows. Sealed, so the UI's `switch` must handle
/// every state.
sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

/// Products are loading.
final class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Products failed to load (search can't run either).
final class HomeFailure extends HomeState {
  const HomeFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// Products loaded. [search] says what the list should show.
final class HomeSuccess extends HomeState {
  HomeSuccess({
    required List<Product> products,
    this.search = const SearchIdle(),
  }) : products = List.unmodifiable(products);

  final List<Product> products;
  final ProductSearch search;

  HomeSuccess copyWith({ProductSearch? search}) {
    return HomeSuccess(products: products, search: search ?? this.search);
  }

  @override
  List<Object?> get props => [products, search];
}

/// The search part of [HomeSuccess].
sealed class ProductSearch extends Equatable {
  const ProductSearch();

  @override
  List<Object?> get props => [];
}

/// No query: show every product.
final class SearchIdle extends ProductSearch {
  const SearchIdle();
}

/// Waiting for the user to stop typing.
final class SearchInProgress extends ProductSearch {
  const SearchInProgress(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

/// Search finished. [results] may be empty.
final class SearchCompleted extends ProductSearch {
  SearchCompleted({required this.query, required List<Product> results})
    : results = List.unmodifiable(results);

  final String query;
  final List<Product> results;

  @override
  List<Object?> get props => [query, results];
}
