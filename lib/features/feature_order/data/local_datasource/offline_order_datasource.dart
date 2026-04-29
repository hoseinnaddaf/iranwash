import 'package:drift/drift.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/order_dao.dart';
import 'package:iranwash/core/database/daos/order_service_dao.dart';
import 'package:iranwash/features/feature_order/data/model/order_request.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart'
    as orders_model;
import 'package:iranwash/features/feature_order/data/model/service_model.dart';

/// کلاس منبع داده محلی برای سفارش‌های آفلاین
class OfflineOrderDataSource {
  final OrderDao _orderDao;
  final OrderServiceDao _orderServiceDao;

  OfflineOrderDataSource(AppDatabase db)
    : _orderDao = OrderDao(db),
      _orderServiceDao = OrderServiceDao(db);

  /// ثبت سفارش جدید به صورت آفلاین
  Future<int> saveOfflineOrder(
    OrderRequest orderRequest,
    String customerName,
  ) async {
    try {
      // 1. ایجاد رکورد سفارش در جدول سفارش‌ها
      final orderCompanion = OrdersTableCompanion.insert(
        customer: customerName,
        address: orderRequest.address ?? '',
        getDate: orderRequest.getDate ?? '',
        backDate: const Value(null),
        inDriver: const Value(null),
        outDriver: const Value(''),
        statusId: 1, // وضعیت "در انتظار بررسی"
        statusName: 'در انتظار بررسی',
        payStatus: Value(orderRequest.payStatus),
        areaId: Value(orderRequest.areaId),
        areaName: Value(orderRequest.areaName),
        source: Value('offline'), // برچسب آفلاین برای تمایز از سفارش‌های آنلاین
      );

      // ثبت سفارش و دریافت شناسه جدید
      final orderId = await _orderDao.insertOrder(orderCompanion);
      print('سفارش آفلاین با شناسه $orderId ایجاد شد.');

      // 2. ثبت خدمات سفارش در جدول خدمات سفارش
      for (var carpetItem in orderRequest.carpets) {
        final serviceCompanion = OrderServicesTableCompanion.insert(
          orderId: orderId,
          serviceId: carpetItem.id,
          count: carpetItem.count,
          description: Value(carpetItem.description),
          serviceName: const Value(null),
        );

        await _orderServiceDao.insertOrderService(serviceCompanion);
      }

      print('همه خدمات سفارش آفلاین با موفقیت ثبت شدند.');
      return orderId;
    } catch (e) {
      print('خطا در ثبت سفارش آفلاین: $e');
      rethrow;
    }
  }

  /// دریافت سفارش‌های آفلاین
  Future<List<orders_model.Datum>> getOfflineOrders() async {
    try {
      final offlineOrders = await _orderDao.getFilteredOrders(
        source: 'offline',
      );

      return offlineOrders.map((order) {
        return orders_model.Datum(
          id: order.id,
          customer: order.customer,
          address: order.address,
          getDate: order.getDate,
          backDate: order.backDate ?? '',
          inDriver: order.inDriver ?? '',
          outDriver: order.outDriver,
          status: orders_model.OrderStatus(
            id: order.statusId,
            name: order.statusName,
          ),
          payStatus: order.payStatus,
          area: orders_model.Area(
            id: order.areaId ?? 0,
            name: order.areaName ?? '',
          ),
        );
      }).toList();
    } catch (e) {
      print('خطا در دریافت سفارش‌های آفلاین: $e');
      return [];
    }
  }

  /// دریافت خدمات یک سفارش آفلاین
  Future<List<ServiceItem>> getOfflineOrderServices(int orderId) async {
    try {
      final orderServices = await _orderServiceDao.getOrderServices(orderId);

      return orderServices.map((service) {
        return ServiceItem(
          id: service.serviceId,
          name: service.serviceName ?? 'خدمت نامشخص',
          count: service.count,
          description: service.description ?? '',
        );
      }).toList();
    } catch (e) {
      print('خطا در دریافت خدمات سفارش آفلاین: $e');
      return [];
    }
  }
}

/// کلاس کمکی برای نگهداری اطلاعات خدمات
class ServiceItem {
  final int id;
  final String name;
  final int count;
  final String description;

  ServiceItem({
    required this.id,
    required this.name,
    required this.count,
    required this.description,
  });
}
