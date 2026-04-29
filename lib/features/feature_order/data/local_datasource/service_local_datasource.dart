import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/service_dao.dart';
import 'package:iranwash/features/feature_order/data/model/service_model.dart';

/// کلاس منبع داده محلی برای خدمات
class ServiceLocalDataSource {
  final ServiceDao _serviceDao;

  ServiceLocalDataSource(AppDatabase db) : _serviceDao = ServiceDao(db);

  /// ذخیره خدمات در دیتابیس محلی
  Future<void> saveServices(
    ServiceModel services, {
    bool cleanFirst = true,
  }) async {
    await _serviceDao.saveServices(services, cleanFirst: cleanFirst);
  }

  /// دریافت تمام خدمات از دیتابیس محلی
  Future<ServiceModel> getAllServices() async {
    final servicesData = await _serviceDao.getAllServices();
    return _serviceDao.mapServicesFromDb(servicesData);
  }

  /// حذف تمام خدمات از دیتابیس محلی
  Future<void> deleteAllServices() async {
    await _serviceDao.deleteAllServices();
  }
}
