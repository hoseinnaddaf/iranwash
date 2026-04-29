import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/tables/service_table.dart';
import 'package:iranwash/features/feature_order/data/model/service_model.dart';

part 'service_dao.g.dart';

@DriftAccessor(tables: [ServicesTable])
class ServiceDao extends DatabaseAccessor<AppDatabase> with _$ServiceDaoMixin {
  ServiceDao(AppDatabase db) : super(db);

  /// ذخیره خدمات در دیتابیس محلی
  Future<void> saveServices(
    ServiceModel services, {
    bool cleanFirst = true,
  }) async {
    try {
      debugPrint('Starting to save services...');
      // حذف تمام خدمات قبلی
      if (cleanFirst) {
        await deleteAllServices();
        debugPrint('Previous services deleted successfully');
      } else {
        debugPrint('Skipping deletion of previous services');
      }

      // ذخیره خدمات جدید
      for (var service in services.data) {
        await into(servicesTable).insert(
          ServicesTableCompanion(
            id: Value(service.id),
            name: Value(service.name),
            price: Value(service.price),
            inputMode: Value(service.inputMode),
          ),
          mode:
              InsertMode
                  .insertOrReplace, // Use replace strategy to avoid conflicts
        );
      }
      debugPrint('New services saved successfully');
    } catch (e, stackTrace) {
      debugPrint('Error saving services: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// دریافت تمام خدمات از دیتابیس محلی
  Future<List<ServicesTableData>> getAllServices() async {
    try {
      debugPrint('Fetching all services...');
      final services = await select(servicesTable).get();
      debugPrint('Found ${services.length} services');
      return services;
    } catch (e, stackTrace) {
      debugPrint('Error fetching services: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// حذف تمام خدمات از دیتابیس محلی
  Future<void> deleteAllServices() async {
    try {
      debugPrint('Deleting all services...');
      await delete(servicesTable).go();
      debugPrint('All services deleted successfully');
    } catch (e, stackTrace) {
      debugPrint('Error deleting services: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// تبدیل ServicesTableData به ServiceModel
  ServiceModel mapServicesFromDb(List<ServicesTableData> servicesData) {
    try {
      debugPrint('Mapping ${servicesData.length} services from database...');

      final List<Datum> data =
          servicesData
              .map(
                (service) => Datum(
                  id: service.id,
                  name: service.name,
                  price: service.price,
                  inputMode: service.inputMode,
                ),
              )
              .toList();

      debugPrint(
        'Successfully mapped services to model: ${data.length} services',
      );
      return ServiceModel(data: data);
    } catch (e, stackTrace) {
      debugPrint('Error mapping services: $e');
      debugPrint('Stack trace: $stackTrace');
      // Return empty model instead of throwing to prevent crashes
      return ServiceModel(data: []);
    }
  }
}
