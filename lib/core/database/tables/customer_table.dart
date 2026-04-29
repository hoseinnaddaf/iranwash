import 'package:drift/drift.dart';

// تعریف جدول مشتریان در دیتابیس محلی
class CustomersTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().nullable()();
  TextColumn get family => text().nullable()();
  TextColumn get fullName => text().nullable()();
  TextColumn get mobile => text()();
  TextColumn get mobile2 => text().nullable()();
  TextColumn get address => text().nullable()();
  IntColumn get areaId => integer()();
  TextColumn get areaName => text().nullable()();
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  TextColumn get syncOperation => text().withDefault(const Constant('none'))();
  IntColumn get syncTimestamp => integer().nullable()();
}
