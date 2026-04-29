import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/tables/area_table.dart';
import 'package:iranwash/features/feature_order/data/model/area_model.dart';

part 'area_dao.g.dart';

@DriftAccessor(tables: [AreasTable])
class AreaDao extends DatabaseAccessor<AppDatabase> with _$AreaDaoMixin {
  AreaDao(AppDatabase db) : super(db);

  /// ذخیره مناطق در دیتابیس محلی
  Future<void> saveAreas(AreaModel areas, {bool cleanFirst = true}) async {
    try {
      debugPrint('Starting to save areas...');
      // حذف تمام مناطق قبلی
      if (cleanFirst) {
        await deleteAllAreas();
        debugPrint('Previous areas deleted successfully');
      } else {
        debugPrint('Skipping deletion of previous areas');
      }

      // ذخیره مناطق جدید
      for (var area in areas.data) {
        for (var child in area.children) {
          await into(areasTable).insert(
            AreasTableCompanion.insert(
              id: Value(child.id),
              name: child.name,
              parentId: Value(area.id),
              parentName: Value(area.name),
            ),
            mode:
                InsertMode
                    .insertOrReplace, // Use replace strategy to avoid conflicts
          );
        }
      }
      debugPrint('New areas saved successfully');
    } catch (e, stackTrace) {
      debugPrint('Error saving areas: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// دریافت تمام مناطق از دیتابیس محلی
  Future<List<AreasTableData>> getAllAreas() async {
    try {
      debugPrint('Fetching all areas...');
      final areas = await select(areasTable).get();
      debugPrint('Found ${areas.length} areas');
      return areas;
    } catch (e, stackTrace) {
      debugPrint('Error fetching areas: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// حذف تمام مناطق از دیتابیس محلی
  Future<void> deleteAllAreas() async {
    try {
      debugPrint('Deleting all areas...');
      await delete(areasTable).go();
      debugPrint('All areas deleted successfully');
    } catch (e, stackTrace) {
      debugPrint('Error deleting areas: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// تبدیل AreasTableData به AreaModel
  AreaModel mapAreasFromDb(List<AreasTableData> areasData) {
    try {
      debugPrint('Mapping ${areasData.length} areas from database...');
      // گروه‌بندی مناطق بر اساس parentId
      final Map<int?, List<AreasTableData>> groupedAreas = {};
      final Map<int, AreasTableData> areasById = {};

      // First create a map of all areas by ID for quick lookup
      for (var area in areasData) {
        areasById[area.id] = area;
        if (!groupedAreas.containsKey(area.parentId)) {
          groupedAreas[area.parentId] = [];
        }
        groupedAreas[area.parentId]!.add(area);
      }

      // تبدیل به مدل AreaModel
      final List<Datum> data = [];
      for (var entry in groupedAreas.entries) {
        if (entry.key != null) {
          // مناطق فرزند - safely find parent area or create a placeholder
          AreasTableData? parentArea;
          try {
            parentArea = areasById[entry.key!];
          } catch (e) {
            debugPrint('Warning: Parent area with ID ${entry.key} not found');
          }

          // If parent not found, use the first child's parent information
          if (parentArea == null && entry.value.isNotEmpty) {
            final firstChild = entry.value.first;
            data.add(
              Datum(
                id: entry.key!,
                name: firstChild.parentName ?? 'نامشخص',
                children:
                    entry.value
                        .map((child) => Child(id: child.id, name: child.name))
                        .toList(),
              ),
            );
          } else if (parentArea != null) {
            data.add(
              Datum(
                id: parentArea.id,
                name: parentArea.name,
                children:
                    entry.value
                        .map((child) => Child(id: child.id, name: child.name))
                        .toList(),
              ),
            );
          }
        }
      }

      // If data is empty but we have areas, create a simple structure
      if (data.isEmpty && areasData.isNotEmpty) {
        // Create areas without parent-child relationship
        for (var area in areasData) {
          data.add(
            Datum(
              id: area.id,
              name: area.name,
              children: [], // No children
            ),
          );
        }
      }

      debugPrint('Successfully mapped areas to model: ${data.length} areas');
      return AreaModel(data: data);
    } catch (e, stackTrace) {
      debugPrint('Error mapping areas: $e');
      debugPrint('Stack trace: $stackTrace');

      // Return empty model instead of throwing to prevent crashes
      return AreaModel(data: []);
    }
  }
}
