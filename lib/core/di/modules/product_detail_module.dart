import 'package:get_it/get_it.dart';

import '../../../features/product_detail/data/datasources/product_detail_remote_data_source.dart';
import '../../../features/product_detail/data/repositories/product_detail_repository_impl.dart';
import '../../../features/product_detail/domain/repositories/product_detail_repository.dart';
import '../../../features/product_detail/domain/usecases/get_product_detail.dart';
import '../../../features/product_detail/presentation/bloc/product_detail_cubit.dart';
import '../../network/api_client.dart';

/// Registers the Product Detail feature.
void registerProductDetailModule(GetIt getIt) {
  getIt
    ..registerLazySingleton<ProductDetailRemoteDataSource>(
      () => ProductDetailRemoteDataSourceImpl(getIt<ApiClient>()),
    )
    ..registerLazySingleton<ProductDetailRepository>(
      () => ProductDetailRepositoryImpl(getIt<ProductDetailRemoteDataSource>()),
    )
    ..registerLazySingleton<GetProductDetail>(
      () => GetProductDetail(getIt<ProductDetailRepository>()),
    )
    ..registerFactory<ProductDetailCubit>(
      () => ProductDetailCubit(getIt<GetProductDetail>()),
    );
}
