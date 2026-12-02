import '../entities/product.dart';

/// Filters already-loaded products by title (case-insensitive, matches
/// anywhere in the title). An empty or blank query returns every product.
final class SearchProducts {
  const SearchProducts();

  List<Product> call(List<Product> products, String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return products;
    return products
        .where((product) => product.title.toLowerCase().contains(needle))
        .toList();
  }
}
