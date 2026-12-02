import 'package:get_it/get_it.dart';

import '../../network/api_client.dart';
import '../../network/dio_api_client.dart';

/// Registers app-wide services that features depend on.
void registerCoreModule(GetIt getIt) {
  getIt.registerLazySingleton<ApiClient>(
    DioApiClient.withDefaults,
    dispose: (client) => client.close(),
  );
}
