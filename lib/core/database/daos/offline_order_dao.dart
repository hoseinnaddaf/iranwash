import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/tables/offline_order_table.dart';
import 'package:iranwash/features/feature_order/data/model/order_request.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';
import 'package:intl/intl.dart';

part 'offline_order_dao.g.dart';

@DriftAccessor(tables: [OfflineOrdersTable])
class OfflineOrderDao extends DatabaseAccessor<AppDatabase>
    with _$OfflineOrderDaoMixin {
  OfflineOrderDao(AppDatabase db) : super(db);

  /// ثبت سفارش آفلاین جدید
  Future<int> insertOfflineOrder(OfflineOrdersTableCompanion companion) async {
    try {
      debugPrint('Inserting new offline order...');
      final id = await into(offlineOrdersTable).insert(companion);
      debugPrint('Inserted offline order with ID: $id');
      return id;
    } catch (e, stackTrace) {
      debugPrint('Error inserting offline order: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// دریافت همه سفارشات آفلاین
  Future<List<OfflineOrdersTableData>> getAllOfflineOrders() async {
    try {
      debugPrint('Fetching all offline orders...');
      final query = select(offlineOrdersTable)
        ..orderBy([(t) => OrderingTerm.desc(t.id)]);

      final orders = await query.get();
      debugPrint('Found ${orders.length} offline orders');
      return orders;
    } catch (e, stackTrace) {
      debugPrint('Error fetching offline orders: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// دریافت سفارشات آفلاین که هنوز با سرور همگام نشده‌اند
  Future<List<OfflineOrdersTableData>> getUnsyncedOfflineOrders() async {
    try {
      debugPrint('Fetching unsynced offline orders...');
      final query =
          select(offlineOrdersTable)
            ..where((t) => t.isSynced.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.id)]);

      final orders = await query.get();
      debugPrint('Found ${orders.length} unsynced offline orders');
      return orders;
    } catch (e, stackTrace) {
      debugPrint('Error fetching unsynced offline orders: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// علامت‌گذاری سفارش به عنوان همگام‌شده با سرور
  Future<bool> markOrderAsSynced(int orderId) async {
    try {
      debugPrint('Marking offline order $orderId as synced...');
      final count = await (update(offlineOrdersTable)..where(
        (t) => t.id.equals(orderId),
      )).write(const OfflineOrdersTableCompanion(isSynced: Value(true)));

      debugPrint('Updated $count offline orders');
      return count > 0;
    } catch (e, stackTrace) {
      debugPrint('Error marking order as synced: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// آپدیت کردن سفارش آفلاین با اطلاعات دریافتی از سرور
  Future<bool> updateOrderWithServerResponse(
    int offlineOrderId,
    OrderResponse serverResponse,
  ) async {
    try {
      debugPrint(
        'Updating offline order $offlineOrderId with server response data...',
      );

      final now = DateTime.now();
      final syncedAt = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);

      final count = await (update(offlineOrdersTable)
        ..where((t) => t.id.equals(offlineOrderId))).write(
        OfflineOrdersTableCompanion(
          serverOrderId: Value(serverResponse.id),
          totalPrice: Value(serverResponse.price),
          payPrice: Value(serverResponse.payPrice),
          transPrice: Value(serverResponse.transPrice),
          serverStatus: Value(serverResponse.status.name),
          serverStatusId: Value(serverResponse.status.id),
          syncedAt: Value(syncedAt),
          isSynced: const Value(true),
        ),
      );

      debugPrint(
        'Updated offline order with server data. Affected rows: $count',
      );
      return count > 0;
    } catch (e, stackTrace) {
      debugPrint('Error updating offline order with server response: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// دریافت سفارش آفلاین با شناسه خاص
  Future<OfflineOrdersTableData?> getOfflineOrderById(int id) async {
    try {
      debugPrint('Fetching offline order with ID: $id');
      final query = select(offlineOrdersTable)..where((t) => t.id.equals(id));
      final order = await query.getSingleOrNull();

      if (order != null) {
        debugPrint('Found offline order: ${order.customerName}');
      } else {
        debugPrint('No offline order found with ID: $id');
      }

      return order;
    } catch (e, stackTrace) {
      debugPrint('Error fetching offline order by ID: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// حذف سفارش آفلاین
  Future<int> deleteOfflineOrder(int id) async {
    try {
      debugPrint('Deleting offline order $id...');
      final count =
          await (delete(offlineOrdersTable)
            ..where((t) => t.id.equals(id))).go();

      debugPrint('Deleted $count offline orders');
      return count;
    } catch (e, stackTrace) {
      debugPrint('Error deleting offline order: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// تبدیل OrderRequest به OfflineOrdersTableCompanion
  OfflineOrdersTableCompanion orderRequestToCompanion(
    OrderRequest request,
    String customerName,
    String customerMobile,
    String? customerMobile2,
    int? areaId,
    String? areaName,
    int shippingCost,
    int discount,
  ) {
    final now = DateTime.now();
    final createdAt = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);

    return OfflineOrdersTableCompanion(
      customerName: Value(customerName),
      customerMobile: Value(customerMobile),
      customerMobile2: Value(customerMobile2),
      address: Value(request.address ?? ''),
      areaId: Value(areaId ?? 0),
      areaName: Value(areaName),
      receiveDate: Value(request.getDate ?? ''),
      payStatus: Value(request.payStatus),
      latitude: Value(request.latitude),
      longitude: Value(request.longitude),
      shippingCost: Value(shippingCost),
      discount: Value(discount),
      createdAt: Value(createdAt),
      isSynced: const Value(false),
    );
  }
}
