import 'package:get_it/get_it.dart';

import 'modules/cart_module.dart';
import 'modules/core_module.dart';
import 'modules/home_module.dart';
import 'modules/navigation_module.dart';
import 'modules/product_detail_module.dart';

/// The app's single dependency container.
///
/// Classes never read from [getIt] themselves; they receive what they need
/// through their constructors. [getIt] is only used where objects are
/// assembled: the modules in `core/di/modules/`, and the places that create
/// a screen's Cubit/Bloc (e.g. `BlocProvider(create: (_) => getIt<...>())`).
///
/// Registration conventions:
/// - API client, data sources, repositories, use cases: `registerLazySingleton`.
/// - Cubits/Blocs: `registerFactory`, so each screen gets a fresh instance
///   that its `BlocProvider` closes. App-wide ones (navigation, cart) are
///   lazy singletons that DI closes.
/// - Anything holding resources (e.g. Dio): pass a `dispose:` callback.
final GetIt getIt = GetIt.instance;

/// Registers every dependency. Call once at app start-up, before `runApp`.
///
/// Modules from `core/di/modules/` are registered here in order:
/// core first, then features, because features depend on core.
Future<void> configureDependencies() async {
  registerCoreModule(getIt);
  registerNavigationModule(getIt);
  registerCartModule(getIt);
  registerHomeModule(getIt);
  registerProductDetailModule(getIt);
}
