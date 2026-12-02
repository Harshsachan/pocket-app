import 'package:get_it/get_it.dart';

import '../../../features/cart/presentation/bloc/cart_cubit.dart';

/// Registers the app-wide cart.
///
/// A lazy singleton (like navigation) because Home, Product Detail and Cart
/// all share one cart. Provided once at the app root; DI closes it.
void registerCartModule(GetIt getIt) {
  getIt.registerLazySingleton<CartCubit>(
    CartCubit.new,
    dispose: (cubit) => cubit.close(),
  );
}
