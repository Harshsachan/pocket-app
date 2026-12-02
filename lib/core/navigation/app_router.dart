import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/product_detail/presentation/pages/product_detail_page.dart';
import 'app_routes.dart';
import 'navigation_cubit.dart';
import 'navigation_state.dart';

/// Navigator 2.0 delegate: turns the [NavigationCubit]'s stack into pages.
///
/// - The cubit's stack is the only navigation state.
/// - [_screenFor] is the only place that maps a route to a screen.
/// - When the Navigator removes a page itself (app-bar back arrow, Android
///   back button), the cubit is told so the two stay in sync.
/// - Android back closes an open dialog or bottom sheet before a screen,
///   and exits the app on the first screen.
///
/// Whoever creates this delegate must call [dispose].
class AppRouterDelegate extends RouterDelegate<AppRoute>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<AppRoute> {
  AppRouterDelegate(this._navigationCubit) {
    _subscription = _navigationCubit.stream.listen((_) => notifyListeners());
  }

  final NavigationCubit _navigationCubit;
  late final StreamSubscription<NavigationState> _subscription;

  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final stack = _navigationCubit.state.stack;
    return Navigator(
      key: navigatorKey,
      pages: [
        for (var index = 0; index < stack.length; index++)
          MaterialPage<void>(
            key: _pageKey(index, stack[index]),
            child: _screenFor(stack[index]),
          ),
      ],
      onDidRemovePage: _onDidRemovePage,
    );
  }

  /// The single route→screen mapping for the whole app.
  Widget _screenFor(AppRoute route) {
    return switch (route) {
      HomeRoute() => const HomePage(),
      ProductDetailRoute(:final productId) => ProductDetailPage(
        productId: productId,
      ),
      CartRoute() => const CartPage(),
    };
  }

  /// Unique per position and route, so two screens of the same kind with
  /// different data (e.g. two product details) are never confused.
  static LocalKey _pageKey(int index, AppRoute route) {
    return ValueKey<(int, AppRoute)>((index, route));
  }

  /// Syncs the cubit when the Navigator removed the top page on its own.
  /// A page the cubit already removed is ignored, so nothing pops twice.
  void _onDidRemovePage(Page<Object?> page) {
    final state = _navigationCubit.state;
    final topKey = _pageKey(state.stack.length - 1, state.current);
    if (page.key == topKey) _navigationCubit.pop();
  }

  /// Not used: the app has no deep links or URLs.
  @override
  Future<void> setNewRoutePath(AppRoute configuration) {
    return SynchronousFuture<void>(null);
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
