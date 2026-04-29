import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/tables/offline_order_service_table.dart';

part 'offline_order_service_dao.g.dart';

@DriftAccessor(tables: [OfflineOrderServicesTable])
class OfflineOrderServiceDao extends DatabaseAccessor<AppDatabase>
    with _$OfflineOrderServiceDaoMixin {
  OfflineOrderServiceDao(AppDatabase db) : super(db);

  /// افزودن خدمت به سفارش آفلاین
  Future<int> insertOfflineOrderService(
    OfflineOrderServicesTableCompanion companion,
  ) async {
    try {
      debugPrint('Inserting new offline order service...');
      final id = await into(offlineOrderServicesTable).insert(companion);
      debugPrint('Inserted offline order service with ID: $id');
      return id;
    } catch (e, stackTrace) {
      debugPrint('Error inserting offline order service: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// دریافت خدمات یک سفارش آفلاین
  Future<List<OfflineOrderServicesTableData>> getOfflineOrderServices(
    int offlineOrderId,
  ) async {
    try {
      debugPrint('Fetching services for offline order $offlineOrderId...');
      final query = select(offlineOrderServicesTable)
        ..where((t) => t.offlineOrderId.equals(offlineOrderId));

      final services = await query.get();
      debugPrint('Found ${services.length} services for offline order');
      return services;
    } catch (e, stackTrace) {
      debugPrint('Error fetching offline order services: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// حذف تمام خدمات یک سفارش آفلاین
  Future<int> deleteOfflineOrderServices(int offlineOrderId) async {
    try {
      debugPrint('Deleting services for offline order $offlineOrderId...');
      final count =
          await (delete(offlineOrderServicesTable)
            ..where((t) => t.offlineOrderId.equals(offlineOrderId))).go();

      debugPrint('Deleted $count offline order services');
      return count;
    } catch (e, stackTrace) {
      debugPrint('Error deleting offline order services: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// ایجاد Companion برای خدمت سفارش
  OfflineOrderServicesTableCompanion createServiceCompanion({
    required int offlineOrderId,
    required int serviceId,
    required String serviceName,
    required int count,
    required int price,
    String? description,
    int? meter,
  }) {
    return OfflineOrderServicesTableCompanion(
      offlineOrderId: Value(offlineOrderId),
      serviceId: Value(serviceId),
      serviceName: Value(serviceName),
      count: Value(count),
      price: Value(price),
      description: Value(description),
      meter: Value(meter),
    );
  }
}
