import 'package:get_it/get_it.dart';

import '../../navigation/navigation_cubit.dart';

/// Registers the app's single navigation stack.
///
/// A lazy singleton (not a factory like other Cubits) because the whole
/// app shares one stack. It is provided once at the app root, and DI
/// closes it.
void registerNavigationModule(GetIt getIt) {
  getIt.registerLazySingleton<NavigationCubit>(
    NavigationCubit.new,
    dispose: (cubit) => cubit.close(),
  );
}
