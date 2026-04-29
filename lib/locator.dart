import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:get_it/get_it.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/request_dao.dart';
import 'package:iranwash/core/database/daos/area_dao.dart';
import 'package:iranwash/core/database/daos/service_dao.dart';
import 'package:iranwash/core/database/daos/customer_dao.dart';
import 'package:iranwash/core/services/connectivity_service.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/features/feature_auth/data/data_source/auth_api_provider.dart';
import 'package:iranwash/features/feature_auth/domain/repositories/auth_repository.dart';
import 'package:iranwash/features/feature_order/data/api_provider/order_api_provider.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/order_local_datasource.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository_offline.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_cubit.dart';
import 'package:iranwash/features/feature_request/data/data_source/local/request_local_datasource.dart';
import 'package:iranwash/features/feature_request/data/data_source/remote/request_remote_datasource.dart';
import 'package:iranwash/features/feature_request/domain/repositories/request_repository.dart';
import 'package:iranwash/features/feature_request/presentaion/blocs/request/request_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/utils/prefs_operator.dart';
import 'features/feature_customer/data/local_datasource/customer_local_datasource.dart';
import 'features/feature_customer/domain/repository/customer_repository.dart';
import 'features/feature_intro/data/data_source/intro_api_provider.dart';
import 'features/feature_intro/domain/repositories/splash_repository.dart';
import 'package:iranwash/features/feature_customer/data/api_provider/customer_api_provider.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_cubit.dart';
import 'features/feature_order/data/local_datasource/area_local_datasource.dart';
import 'features/feature_order/data/local_datasource/service_local_datasource.dart';
import 'features/feature_order/presentation/blocs/service/service_cubit.dart';

GetIt locator = GetIt.instance;

Future<void> initLocator() async {
  // Core services
  locator.registerSingleton<Dio>(Dio());
  locator.registerSingleton<Connectivity>(Connectivity());
  locator.registerSingleton<NetworkInfo>(NetworkInfo(locator<Connectivity>()));

  // Shared Preferences
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  locator.registerSingleton<SharedPreferences>(sharedPreferences);
  locator.registerSingleton<PrefsOperator>(PrefsOperator());

  // Database
  final appDatabase = AppDatabase();
  locator.registerSingleton<AppDatabase>(appDatabase);

  // DAOs
  locator.registerSingleton<RequestDao>(RequestDao(appDatabase));
  locator.registerSingleton<AreaDao>(AreaDao(appDatabase));
  locator.registerSingleton<ServiceDao>(ServiceDao(appDatabase));
  locator.registerSingleton<CustomerDao>(CustomerDao(appDatabase));

  // Local Data Sources
  locator.registerSingleton<RequestLocalDataSource>(
    RequestLocalDataSource(locator<RequestDao>()),
  );
  locator.registerSingleton<AreaLocalDataSource>(
    AreaLocalDataSource(appDatabase),
  );
  locator.registerSingleton<ServiceLocalDataSource>(
    ServiceLocalDataSource(appDatabase),
  );
  locator.registerSingleton<CustomerLocalDataSource>(
    CustomerLocalDataSource(appDatabase),
  );

  // API Providers
  locator.registerSingleton<IntroApiProvider>(IntroApiProvider(locator()));
  locator.registerSingleton<AuthApiProvider>(AuthApiProvider(locator()));
  locator.registerSingleton<RequestRemoteDataSource>(
    RequestRemoteDataSource(locator<Dio>()),
  );
  locator.registerSingleton<OrderApiProvider>(OrderApiProvider(locator()));
  locator.registerSingleton<CustomerApiProvider>(
    CustomerApiProvider(locator()),
  );

  // Repositories
  locator.registerSingleton<SplashRepository>(SplashRepository(locator()));
  locator.registerSingleton<AuthRepository>(AuthRepository(locator()));

  // Request Repository
  locator.registerSingleton<RequestRepository>(
    RequestRepository(
      remoteDataSource: locator<RequestRemoteDataSource>(),
      localDataSource: locator<RequestLocalDataSource>(),
      networkInfo: locator<NetworkInfo>(),
    ),
  );

  // Order Repository
  final onlineOrderRepository = OrderRepository(
    locator(),
    localDataSource: OrderLocalDataSource(appDatabase),
  );
  locator.registerSingleton<OrderRepository>(
    onlineOrderRepository,
    instanceName: 'onlineOrderRepository',
  );

  locator.registerSingleton<OrderRepository>(
    OrderRepositoryOffline(
      onlineRepository: onlineOrderRepository,
      database: appDatabase,
      connectivity: locator<Connectivity>(),
    ),
  );

  // Customer Repository
  locator.registerSingleton<CustomerRepository>(
    CustomerRepository(
      locator<CustomerApiProvider>(),
      locator<CustomerLocalDataSource>(),
      locator<NetworkInfo>(),
    ),
  );

  // BLoCs/Cubits
  locator.registerFactory<RequestCubit>(
    () => RequestCubit(locator<RequestRepository>()),
  );

  // Connectivity Service
  locator.registerSingleton<ConnectivityService>(
    ConnectivityService(locator<NetworkInfo>()),
  );

  // Area Cubit
  locator.registerFactory<AreaCubit>(
    () => AreaCubit(locator<OrderRepository>()),
  );

  // Service Cubit
  locator.registerFactory<ServiceCubit>(
    () => ServiceCubit(locator<OrderRepository>()),
  );

  // Order Detail Cubit
  locator.registerFactory<OrderDetailCubit>(
    () => OrderDetailCubit(locator<OrderRepository>()),
  );
}
