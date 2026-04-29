import 'package:drift/drift.dart';

/// جدول خدمات در دیتابیس محلی
class ServicesTable extends Table {
  @override
  String get tableName => 'services';

  // فیلدهای اصلی جدول
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get price => integer()();
  TextColumn get inputMode => text().withDefault(const Constant('count'))();

  // فیلدهای مورد نیاز برای قابلیت آفلاین
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  TextColumn get syncOperation => text().withDefault(const Constant('none'))();
  IntColumn get syncTimestamp => integer().withDefault(Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
