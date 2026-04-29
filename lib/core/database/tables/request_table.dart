import 'package:drift/drift.dart';

/// جدول درخواست‌ها در دیتابیس محلی
class RequestsTable extends Table {
  @override
  String get tableName => 'requests';

  // فیلدهای اصلی جدول
  IntColumn get id => integer().autoIncrement()();

  // فیلدهای مربوط به مشتری (customer)
  IntColumn get customerId => integer()();
  TextColumn get customerName => text()();
  TextColumn get customerFamily => text()();

  // فیلدهای مربوط به منطقه (area)
  IntColumn get areaId => integer()();
  TextColumn get areaName => text()();

  TextColumn get address => text()();
  TextColumn get mobile => text()();
  TextColumn get mobile2 => text().nullable()();
  TextColumn get getDate => text()();
  TextColumn get backDate => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get status => text()();

  // فیلدهای مورد نیاز برای قابلیت آفلاین
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  TextColumn get syncOperation =>
      text().withDefault(
        const Constant('none'),
      )(); // none, create, update, delete
  IntColumn get syncTimestamp =>
      integer().withDefault(Constant(0))(); // برای ترتیب‌بندی همگام‌سازی‌ها
}
