import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/area_dao.dart';
import 'package:iranwash/features/feature_order/data/model/area_model.dart';

/// کلاس منبع داده محلی برای مناطق
class AreaLocalDataSource {
  final AreaDao _areaDao;

  AreaLocalDataSource(AppDatabase db) : _areaDao = AreaDao(db);

  /// ذخیره مناطق در دیتابیس محلی
  Future<void> saveAreas(AreaModel areas, {bool cleanFirst = true}) async {
    await _areaDao.saveAreas(areas, cleanFirst: cleanFirst);
  }

  /// دریافت تمام مناطق از دیتابیس محلی
  Future<AreaModel> getAllAreas() async {
    final areasData = await _areaDao.getAllAreas();
    return _areaDao.mapAreasFromDb(areasData);
  }

  /// حذف تمام مناطق از دیتابیس محلی
  Future<void> deleteAllAreas() async {
    await _areaDao.deleteAllAreas();
  }
}
