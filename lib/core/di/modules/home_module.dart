import 'package:get_it/get_it.dart';

import '../../../features/home/data/datasources/product_remote_data_source.dart';
import '../../../features/home/data/repositories/product_repository_impl.dart';
import '../../../features/home/domain/repositories/product_repository.dart';
import '../../../features/home/domain/usecases/get_products.dart';
import '../../../features/home/domain/usecases/search_products.dart';
import '../../../features/home/presentation/bloc/home_cubit.dart';
import '../../network/api_client.dart';

/// Registers the Home feature.
void registerHomeModule(GetIt getIt) {
  getIt
    ..registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(getIt<ApiClient>()),
    )
    ..registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(getIt<ProductRemoteDataSource>()),
    )
    ..registerLazySingleton<GetProducts>(
      () => GetProducts(getIt<ProductRepository>()),
    )
    ..registerLazySingleton<SearchProducts>(SearchProducts.new)
    ..registerFactory<HomeCubit>(
      () => HomeCubit(getIt<GetProducts>(), getIt<SearchProducts>()),
    );
}
