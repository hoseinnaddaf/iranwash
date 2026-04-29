import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/common/recources/data_state.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/order_local_datasource.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';

/// کلاس مدیریت همگام‌سازی سفارش‌ها با سرور
class OrderSyncService {
  final OrderRepository _repository;
  final OrderLocalDataSource _localDataSource;
  final Connectivity _connectivity;
  StreamSubscription? _connectivitySubscription;
  bool _isSyncInProgress = false;

  OrderSyncService({
    required OrderRepository repository,
    required AppDatabase database,
    required Connectivity connectivity,
  }) : _repository = repository,
       _localDataSource = OrderLocalDataSource(database),
       _connectivity = connectivity;

  /// شروع پایش وضعیت اتصال و انجام همگام‌سازی در زمان بازیابی اتصال
  void startMonitoring() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((
      ConnectivityResult result,
    ) {
      if (result != ConnectivityResult.none) {
        syncWithServer();
      }
    });
  }

  /// توقف پایش وضعیت اتصال
  void stopMonitoring() {
    _connectivitySubscription?.cancel();
  }

  /// همگام‌سازی با سرور
  Future<void> syncWithServer() async {
    if (_isSyncInProgress) return;

    _isSyncInProgress = true;

    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        _isSyncInProgress = false;
        return;
      }

      // 1. دریافت اطلاعات جدید از سرور
      await _syncOrdersFromServer();

      // 2. ارسال تغییرات محلی به سرور
      await _syncPendingOrdersToServer();
    } catch (e) {
    } finally {
      _isSyncInProgress = false;
    }
  }

  /// همگام‌سازی سفارش‌ها از سرور
  Future<void> _syncOrdersFromServer() async {
    //try {
    // دریافت سفارش‌های عادی (چندین صفحه)
    await _syncMultiplePages(isReadyOrders: false);

    // دریافت سفارش‌های آماده تحویل
    await _syncMultiplePages(isReadyOrders: true);
    /* } catch (e) {
      print('خطا در دریافت سفارش‌ها از سرور: $e');
      rethrow;
    }*/
  }

  /// همگام‌سازی چندین صفحه از سفارشات
  Future<void> _syncMultiplePages({required bool isReadyOrders}) async {
    // تعداد صفحاتی که می‌خواهیم ذخیره کنیم - کاهش یافته برای جلوگیری از سنگینی
    const int pagesToSync = 1; // فقط یک صفحه
    int currentPage = 1;
    bool hasMorePages = true;

    final String orderType = isReadyOrders ? "آماده تحویل" : "عادی";

    while (hasMorePages && currentPage <= pagesToSync) {
      final result =
          isReadyOrders
              ? await _repository.getOrdersReady(
                currentPage,
                null,
                null,
                null,
                latitude: "35.6892", // مقدار پیش‌فرض برای همگام‌سازی
                longitude: "51.3890", // مقدار پیش‌فرض برای همگام‌سازی
              )
              : await _repository.getOrdersNew(
                currentPage,
                null,
                null,
                null,
                latitude: "35.6892", // مقدار پیش‌فرض برای همگام‌سازی
                longitude: "51.3890", // مقدار پیش‌فرض برای همگام‌سازی
              );

      if (result is DataSuccess && result.data != null) {
        final ordersModel = result.data;

        // ذخیره در دیتابیس محلی
        await _localDataSource.saveOrders(
          ordersModel,
          isReadyOrders ? 'ready' : 'new',
        );

        // بررسی آیا صفحه بعدی وجود دارد
        hasMorePages = ordersModel.currentPage < ordersModel.lastPage;
        currentPage++;
      } else if (result is DataFailed) {
        break;
      } else {
        break;
      }
    }
  }

  /// ارسال سفارش‌های در انتظار همگام‌سازی به سرور
  Future<void> _syncPendingOrdersToServer() async {
    try {
      final pendingOrders = await _localDataSource.getPendingSyncOrders();

      for (var order in pendingOrders) {
        // TODO: در آینده می‌توان ارسال تغییرات به سرور را پیاده‌سازی کرد
        await _localDataSource.markAsSynced(order.id);
      }
    } catch (e) {
      rethrow;
    }
  }
}
