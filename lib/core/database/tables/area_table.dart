import 'package:drift/drift.dart';

/// جدول مناطق در دیتابیس محلی
class AreasTable extends Table {
  @override
  String get tableName => 'areas';

  // فیلدهای اصلی جدول
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get parentId => integer().nullable()();
  TextColumn get parentName => text().nullable()();

  // فیلدهای مورد نیاز برای قابلیت آفلاین
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  TextColumn get syncOperation => text().withDefault(const Constant('none'))();
  IntColumn get syncTimestamp => integer().withDefault(Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
