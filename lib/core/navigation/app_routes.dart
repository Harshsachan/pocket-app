import 'package:equatable/equatable.dart';

/// Every screen the app can show.
///
/// Sealed, so the route→screen `switch` in `app_router.dart` must handle
/// every route: adding a route without a screen won't compile.
/// Routes that carry data (e.g. a product id) include it in [props], so
/// two routes with different data are different routes.
sealed class AppRoute extends Equatable {
  const AppRoute();

  @override
  List<Object?> get props => [];
}

final class HomeRoute extends AppRoute {
  const HomeRoute();
}

final class ProductDetailRoute extends AppRoute {
  const ProductDetailRoute(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class CartRoute extends AppRoute {
  const CartRoute();
}
