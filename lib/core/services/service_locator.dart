import 'package:decor_app/core/network/dio_client.dart';
import 'package:decor_app/core/network/internet_connection.dart';
import 'package:decor_app/core/services/secure_storage_helper.dart';
import 'package:decor_app/core/usecase/get_product.dart';
import 'package:decor_app/features/mobile/auth/data/data_sources/auth_data_source.dart';
import 'package:decor_app/features/mobile/auth/data/data_sources/auth_local_data_source.dart';
import 'package:decor_app/features/mobile/auth/data/repositories_impl/auth_repo_imp.dart';
import 'package:decor_app/features/mobile/auth/domain/repositories/auth_repo.dart';
import 'package:decor_app/features/mobile/auth/domain/use_cases/create_user_usecase.dart';
import 'package:decor_app/features/mobile/auth/domain/use_cases/login_user_usecase.dart';
import 'package:decor_app/features/mobile/auth/presentation/blocs/auth_cubit.dart';
import 'package:decor_app/features/mobile/cart/data/datasource/cart_local_datsource.dart';
import 'package:decor_app/features/mobile/cart/data/datasource/cart_remote_datasource.dart';
import 'package:decor_app/features/mobile/cart/data/repo_imp/cart_repo_imp.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/add_to_cart.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/clear_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/get_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/remove_from_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/update_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/presention/controller/cart_cubit.dart';
import 'package:decor_app/features/mobile/cart/presention/controller/product_detailes_cubit.dart';
import 'package:decor_app/features/mobile/home/data/data_sources/remote_home_data_source.dart';
import 'package:decor_app/features/mobile/home/data/repositories_impl/home_repository_imp.dart';
import 'package:decor_app/features/mobile/home/domain/repositories/base_home_repository.dart';
import 'package:decor_app/features/mobile/home/domain/use_cases/categoris_usecase.dart';
import 'package:decor_app/features/mobile/home/domain/use_cases/get_bestseller_usecase.dart';
import 'package:decor_app/features/mobile/home/domain/use_cases/slider_usecase.dart';
import 'package:decor_app/features/mobile/home/presentation/blocs/home_cubit.dart';
import 'package:decor_app/features/mobile/search/data/data_sources/base_remote_data_source/base_api_setting_remote_data_source.dart';
import 'package:decor_app/features/mobile/search/data/data_sources/base_remote_data_source/base_search_remote_data_source.dart';
import 'package:decor_app/features/mobile/search/data/data_sources/remote_data_source_impl/api_setting_remote_data_source_impl.dart';
import 'package:decor_app/features/mobile/search/data/data_sources/remote_data_source_impl/search_remote_data_source_impl.dart';
import 'package:decor_app/features/mobile/search/data/repositories/api_setting_repo_impl.dart';
import 'package:decor_app/features/mobile/search/data/repositories/search_repo_impl.dart';
import 'package:decor_app/features/mobile/search/domain/repositories/base_api_setting_repo.dart';
import 'package:decor_app/features/mobile/search/domain/repositories/base_search_repo.dart';
import 'package:decor_app/features/mobile/search/domain/use_cases/api_setting_use_case.dart';
import 'package:decor_app/features/mobile/search/domain/use_cases/search_use_case.dart';
import 'package:decor_app/features/mobile/search/presentation/blocs/search_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';


final GetIt sl = GetIt.instance;
void setupServiceLocator() async {
  // ✅ Flutter Secure Storage
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  
  // ✅ Core Dependencies
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<SecureStorageHelper>(() => SecureStorageHelper());

  // ✅ Network Info
  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker.createInstance(
      checkTimeout: const Duration(seconds: 10),
      checkInterval: const Duration(seconds: 1),
    ),
  );
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl<InternetConnectionChecker>()),
  );

  // ✅ Auth Layer
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage: sl()),
  );
  sl.registerLazySingleton<DioClient>(() => DioClient(sl()));
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(sl()));
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerLazySingleton<AuthCubit>(
    () => AuthCubit(sl(), signUpUseCase: sl(), loginUseCase: sl()),
  );

  // ✅ Home Layer
  
  sl.registerLazySingleton<BaseHomeRemoteDataSource>(
    () => RemoteHomeRemoteDataSource(),
  );
  sl.registerLazySingleton<BaseHomeRepository>(
    () => HomeRepositoryImp(baseHomeRemoteDataSource: sl()),
  );
  sl.registerLazySingleton<GetSliderUseCase>(
    () => GetSliderUseCase(baseHomeRepository: sl()),
  );
  sl.registerLazySingleton<ProductUsecase>(
    () => ProductUsecase(baseHomeRepository: sl()),
  );
  sl.registerLazySingleton<CategoriesUsecase>(() => CategoriesUsecase(sl()));
  sl.registerLazySingleton<BestSellerUsecase>(
    () => BestSellerUsecase(baseHomeRepository: sl()),
  );
  sl.registerLazySingleton<HomeCubit>(() => HomeCubit(sl(), sl(), sl(), sl()));

  // ✅ Search Layer
  sl.registerLazySingleton<BaseSearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<BaseApiSettingRemoteDataSource>(
    () => ApiSettingRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<BaseApiSettingRepo>(
    () => ApiSettingRepoImpl(apiSettingRemoteDataSource: sl()),
  );
  sl.registerLazySingleton<BaseSearchRepo>(
    () => SearchRepoImpl(sl<Dio>(), searchRemoteDataSource: sl()),
  );
  sl.registerLazySingleton<SearchUseCase>(
    () => SearchUseCase(searchRepo: sl()),
  );
  sl.registerLazySingleton<ApiSettingUseCase>(
    () => ApiSettingUseCase(apiSettingRepo: sl()),
  );
  sl.registerLazySingleton<SearchCubit>(
    () => SearchCubit(searchUseCase: sl(), apiSettingUseCase: sl()),
  );

  // ✅ Cart Layer - مرتب بدون تكرار
  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  
  // Cart UseCases
  sl.registerLazySingleton(() => GetCartUsecase(sl()));
  sl.registerLazySingleton(() => AddToCartUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFromCartUsecase(sl()));
  sl.registerLazySingleton(() => UpdateCartItemUsecase(sl()));
  sl.registerLazySingleton(() => ClearCartUsecase(sl()));
  
  // Cart Cubits
  sl.registerFactory(
    () => CartCubit(
      getCart: sl(),
      addToCart: sl(),
      removeFromCart: sl(),
      updateCartItem: sl(),
      clearCart: sl(),
    ),
  );
  
  sl.registerFactory(() => ProductDetailsCubit(sl()));
}



