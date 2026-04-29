import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:iranwash/common/recources/data_state.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/features/feature_order/data/api_provider/order_api_provider.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/area_local_datasource.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/order_local_datasource.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/service_local_datasource.dart';
import 'package:iranwash/features/feature_order/data/model/area_model.dart'
    as area_model;
import 'package:iranwash/features/feature_order/data/model/insert_order_validation_model.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart'
    as orders_model;
import 'package:iranwash/features/feature_order/data/model/service_model.dart'
    as service_model;
import 'package:iranwash/features/feature_order/data/services/order_sync_service.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';

/// نسخه بهبود یافته repository با پشتیبانی حالت آفلاین
class OrderRepositoryOffline extends OrderRepository {
  final OrderRepository _onlineRepository;
  final AppDatabase _database;
  final OrderLocalDataSource _orderLocalDataSource;
  final AreaLocalDataSource _areaLocalDataSource;
  final ServiceLocalDataSource _serviceLocalDataSource;
  final OrderSyncService _syncService;
  final Connectivity _connectivity;

  OrderRepositoryOffline({
    required OrderRepository onlineRepository,
    required AppDatabase database,
    required Connectivity connectivity,
  }) : _onlineRepository = onlineRepository,
       _database = database,
       _connectivity = connectivity,
       _orderLocalDataSource = OrderLocalDataSource(database),
       _areaLocalDataSource = AreaLocalDataSource(database),
       _serviceLocalDataSource = ServiceLocalDataSource(database),
       _syncService = OrderSyncService(
         repository: onlineRepository,
         database: database,
         connectivity: connectivity,
       ),
       super(
         onlineRepository.apiProvider,
         localDataSource: OrderLocalDataSource(database),
       );

  /// بررسی وضعیت اتصال به اینترنت
  Future<bool> _isOnline() async {
    final result = await _connectivity.checkConnectivity();
    final isOnline = result != ConnectivityResult.none;
    return isOnline;
  }

  @override
  OrderApiProvider get apiProvider => _onlineRepository.apiProvider;

  @override
  Future<DataState> getOrdersNew(
    pageNumber,
    customerId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    //  try {
    // اگر آنلاین باشیم، از API استفاده می‌کنیم
    if (await _isOnline()) {
      //  try {
      final result = await _onlineRepository.getOrdersNew(
        pageNumber,
        customerId,
        date,
        customer_name,
        latitude: latitude,
        longitude: longitude,
      );

      // ذخیره‌سازی در دیتابیس محلی در order_repository.dart انجام می‌شود
      // نیازی به ذخیره‌سازی مجدد نیست

      return result;
      /*} catch (e) {
          print('خطا در دریافت سفارش‌ها از سرور: $e');
          // در صورت خطا، از دیتابیس محلی استفاده می‌کنیم
          return _getOrdersFromLocalDb(customerId, customer_name, date);
        }*/
    } else {
      return _getOrdersFromLocalDb(customerId, customer_name, date);
    }
    /* } catch (e) {
      print('خطای نهایی در getOrdersNew: $e');
      return DataFailed(e.toString());
    }*/
  }

  Future<DataState> _getOrdersFromLocalDb(
    String? customerId,
    String? customer_name,
    String? date,
  ) async {
    try {
      // در حالت آفلاین، از دیتابیس محلی استفاده می‌کنیم
      final localOrders = await _orderLocalDataSource.getFilteredOrdersSync(
        customerName: customer_name,
        getDate: date,
        source: 'new', // فقط سفارشات عادی
      );

      final ordersModel = orders_model.OrdersModel(
        data: localOrders,
        perPage: 10,
        lastPage: 1,
        firstPageUrl: '',
        path: '',
        total: localOrders.length,
        lastPageUrl: '',
        from: 1,
        links: [],
        to: localOrders.length,
        currentPage: 1,
        nextPageUrl: null,
      );

      return DataSuccess(ordersModel);
    } catch (e) {
      return DataFailed('خطا در دریافت سفارش‌ها از دیتابیس محلی: $e');
    }
  }

  @override
  Future<DataState> getOrdersReady(
    pageNumber,
    customerId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    try {
      // اگر آنلاین باشیم، از API استفاده می‌کنیم
      if (await _isOnline()) {
        try {
          final result = await _onlineRepository.getOrdersReady(
            pageNumber,
            customerId,
            date,
            customer_name,
            latitude: latitude,
            longitude: longitude,
          );

          // ذخیره‌سازی در دیتابیس محلی در order_repository.dart انجام می‌شود
          // نیازی به ذخیره‌سازی مجدد نیست

          return result;
        } catch (e) {
          // در صورت خطا، از دیتابیس محلی استفاده می‌کنیم
          return _getReadyOrdersFromLocalDb(
            customerId,
            customer_name,
            date,
            pageNumber,
          );
        }
      } else {
        return _getReadyOrdersFromLocalDb(
          customerId,
          customer_name,
          date,
          pageNumber,
        );
      }
    } catch (e) {
      return DataFailed(e.toString());
    }
  }

  Future<DataState> _getReadyOrdersFromLocalDb(
    String? customerId,
    String? customer_name,
    String? date,
    int pageNumber,
  ) async {
    try {
      // در حالت آفلاین، از دیتابیس محلی با pagination استفاده می‌کنیم
      final perPage = 20;
      final localOrders = await _orderLocalDataSource
          .getReadyOrdersWithPagination(page: pageNumber, perPage: perPage);

      // اعمال فیلترهای اضافی
      List<orders_model.Datum> filteredOrders = localOrders;

      if (customer_name != null && customer_name.isNotEmpty) {
        filteredOrders =
            filteredOrders
                .where((o) => o.customer.contains(customer_name))
                .toList();
      }

      if (date != null && date.isNotEmpty) {
        filteredOrders =
            filteredOrders.where((o) => o.getDate == date).toList();
      }

      // دریافت تعداد کل سفارش‌های آماده برای محاسبه pagination
      final totalCount = await _orderLocalDataSource.getReadyOrdersCount();

      final lastPage = (totalCount / perPage).ceil();
      final from = ((pageNumber - 1) * perPage) + 1;
      final to = (pageNumber * perPage).clamp(0, totalCount);

      final ordersModel = orders_model.OrdersModel(
        data: filteredOrders,
        perPage: perPage,
        lastPage: lastPage,
        firstPageUrl: '',
        path: '',
        total: totalCount,
        lastPageUrl: '',
        from: from,
        links: [],
        to: to,
        currentPage: pageNumber,
        nextPageUrl: pageNumber < lastPage ? 'page=${pageNumber + 1}' : null,
        prevPageUrl: pageNumber > 1 ? 'page=${pageNumber - 1}' : null,
      );

      return DataSuccess(ordersModel);
    } catch (e) {
      return DataFailed('خطا در دریافت سفارش‌های آماده از دیتابیس محلی: $e');
    }
  }

  @override
  Future<DataState> getAreas() async {
    try {
      if (await _isOnline()) {
        try {
          final result = await _onlineRepository.getAreas();
          // در صورت موفقیت، داده‌ها را در دیتابیس محلی ذخیره می‌کنیم
          if (result is DataSuccess) {
            await _areaLocalDataSource.saveAreas(result.data, cleanFirst: true);
          }
          return result;
        } catch (e) {
          // در صورت خطا، از دیتابیس محلی استفاده می‌کنیم
          return _getAreasFromLocalDb();
        }
      } else {
        // در حالت آفلاین، فقط داده‌های محلی را بازیابی می‌کنیم بدون پاک کردن
        return _getAreasFromLocalDb();
      }
    } catch (e) {
      return DataFailed(e.toString());
    }
  }

  Future<DataState> _getAreasFromLocalDb() async {
    try {
      final localAreas = await _areaLocalDataSource.getAllAreas();
      return DataSuccess(localAreas);
    } catch (e) {
      return DataFailed('خطا در دریافت مناطق از دیتابیس محلی: $e');
    }
  }

  @override
  Future<DataState> getServices() async {
    try {
      if (await _isOnline()) {
        try {
          final result = await _onlineRepository.getServices();
          // در صورت موفقیت، داده‌ها را در دیتابیس محلی ذخیره می‌کنیم
          if (result is DataSuccess) {
            await _serviceLocalDataSource.saveServices(
              result.data,
              cleanFirst: true,
            );
          }
          return result;
        } catch (e) {
          // در صورت خطا، از دیتابیس محلی استفاده می‌کنیم
          return _getServicesFromLocalDb();
        }
      } else {
        // در حالت آفلاین، فقط داده‌های محلی را بازیابی می‌کنیم بدون پاک کردن
        return _getServicesFromLocalDb();
      }
    } catch (e) {
      return DataFailed(e.toString());
    }
  }

  Future<DataState> _getServicesFromLocalDb() async {
    try {
      final localServices = await _serviceLocalDataSource.getAllServices();
      return DataSuccess(localServices);
    } catch (e) {
      return DataFailed('خطا در دریافت خدمات از دیتابیس محلی: $e');
    }
  }

  @override
  Future<DataState> submitOrder(String jsonData) {
    return _onlineRepository.submitOrder(jsonData);
  }

  @override
  Future<DataState> deliverOrder(int orderId) {
    return _onlineRepository.deliverOrder(orderId);
  }

  /// همگام‌سازی دستی داده‌ها با سرور
  Future<void> syncWithServer() {
    return _syncService.syncWithServer();
  }

  @override
  OrderLocalDataSource? get localDataSource => _orderLocalDataSource;
}
