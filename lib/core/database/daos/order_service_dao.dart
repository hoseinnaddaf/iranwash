import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/order_service_table.dart';

part 'order_service_dao.g.dart';

/// DAO برای دسترسی به جدول خدمات سفارش
@DriftAccessor(tables: [OrderServicesTable])
class OrderServiceDao extends DatabaseAccessor<AppDatabase>
    with _$OrderServiceDaoMixin {
  OrderServiceDao(AppDatabase db) : super(db);

  /// افزودن یک خدمت به سفارش
  Future<int> insertOrderService(Insertable<OrderServicesTableData> companion) {
    return into(orderServicesTable).insert(companion);
  }

  /// دریافت خدمات یک سفارش با شناسه مشخص
  Future<List<OrderServicesTableData>> getOrderServices(int orderId) {
    return (select(orderServicesTable)
      ..where((t) => t.orderId.equals(orderId))).get();
  }

  /// حذف خدمات یک سفارش
  Future<int> deleteOrderServices(int orderId) {
    return (delete(orderServicesTable)
      ..where((t) => t.orderId.equals(orderId))).go();
  }

  /// به‌روزرسانی نام خدمت
  Future<bool> updateServiceName(int serviceId, String serviceName) async {
    return transaction(() async {
      final affectedRows = await (update(orderServicesTable)..where(
        (t) => t.serviceId.equals(serviceId),
      )).write(OrderServicesTableCompanion(serviceName: Value(serviceName)));
      return affectedRows > 0;
    });
  }

  /// پاکسازی تمام خدمات سفارشات
  Future<int> clearAllOrderServices() {
    return delete(orderServicesTable).go();
  }
}
