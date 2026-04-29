import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:flutter/foundation.dart';
import 'tables/request_table.dart';
import 'tables/order_table.dart';
import 'tables/area_table.dart';
import 'tables/service_table.dart';
import 'tables/order_service_table.dart';
import 'tables/offline_order_table.dart';
import 'tables/offline_order_service_table.dart';
import 'tables/customer_table.dart';
import 'daos/order_dao.dart';
import 'daos/area_dao.dart';
import 'daos/service_dao.dart';
import 'daos/order_service_dao.dart';
import 'daos/offline_order_dao.dart';
import 'daos/offline_order_service_dao.dart';
import 'daos/request_dao.dart';
import 'daos/customer_dao.dart';

part 'app_database.g.dart';

/// کلاس اصلی دیتابیس برنامه که از کتابخانه Drift استفاده می‌کند
@DriftDatabase(
  tables: [
    RequestsTable,
    OrdersTable,
    AreasTable,
    ServicesTable,
    OrderServicesTable,
    OfflineOrdersTable,
    OfflineOrderServicesTable,
    CustomersTable,
  ],
  daos: [
    OrderDao,
    AreaDao,
    ServiceDao,
    OrderServiceDao,
    OfflineOrderDao,
    OfflineOrderServiceDao,
    RequestDao,
    CustomerDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// سازنده کلاس دیتابیس
  AppDatabase() : super(_openConnection());

  /// نسخه اسکیما برای مدیریت مایگریشن‌ها
  @override
  int get schemaVersion => 17; // افزایش عدد نسخه برای اضافه کردن فیلد request_id به جدول offline_orders

  /// تعریف مایگریشن‌ها برای تغییرات آتی دیتابیس
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        try {
          debugPrint('Creating database tables...');
          // ایجاد جداول جدید
          await m.createAll();
          debugPrint('Database tables created successfully');
        } catch (e, stackTrace) {
          debugPrint('Error creating database: $e');
          debugPrint('Stack trace: $stackTrace');
          rethrow;
        }
      },
      onUpgrade: (Migrator m, int from, int to) async {
        try {
          debugPrint('Upgrading database from version $from to $to');

          // Migration برای اضافه کردن customerFamily به جدول offline_orders (version 14)
          if (from < 14) {
            debugPrint(
              'Adding customerFamily column to offline_orders table...',
            );
            await m.addColumn(
              offlineOrdersTable,
              offlineOrdersTable.customerFamily,
            );
            debugPrint('customerFamily column added successfully');
          }

          // Migration برای اضافه کردن فیلدهای سرور به جدول offline_orders (version 15)
          if (from < 15) {
            debugPrint('Adding server fields to offline_orders table...');

            // اضافه کردن فیلدهای جدید با SQL statements
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN server_order_id INTEGER;',
            );
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN total_price INTEGER;',
            );
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN pay_price INTEGER;',
            );
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN trans_price INTEGER;',
            );
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN server_status TEXT;',
            );
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN server_status_id INTEGER;',
            );
            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN synced_at TEXT;',
            );

            debugPrint('Server fields added successfully');
          }

          // Migration برای اضافه کردن فیلد meter به جدول offline_order_services (version 16)
          if (from < 16) {
            debugPrint('Adding meter field to offline_order_services table...');

            await m.database.customStatement(
              'ALTER TABLE offline_order_services ADD COLUMN meter INTEGER;',
            );

            debugPrint('Meter field added successfully');
          }

          // Migration برای اضافه کردن فیلد request_id به جدول offline_orders (version 17)
          if (from < 17) {
            debugPrint('Adding request_id field to offline_orders table...');

            await m.database.customStatement(
              'ALTER TABLE offline_orders ADD COLUMN request_id TEXT;',
            );

            debugPrint('request_id field added successfully');
          }

          debugPrint('Database migration completed successfully');
        } catch (e, stackTrace) {
          debugPrint('Error during database migration: $e');
          debugPrint('Stack trace: $stackTrace');
          rethrow;
        }
      },
      beforeOpen: (details) async {
        try {
          debugPrint('Database version: ${details.versionBefore}');
          debugPrint('Database version after: ${details.versionNow}');
          debugPrint('Database was created: ${details.wasCreated}');
          debugPrint('Database had to be recreated: ${details.hadUpgrade}');

          // بررسی وجود جداول
          final tables =
              await customSelect(
                "SELECT name FROM sqlite_master WHERE type='table'",
              ).get();
          debugPrint(
            'Existing tables: ${tables.map((row) => row.read<String>('name')).join(', ')}',
          );
        } catch (e, stackTrace) {
          debugPrint('Error in beforeOpen: $e');
          debugPrint('Stack trace: $stackTrace');
          rethrow;
        }
      },
    );
  }
}

/// ایجاد اتصال به دیتابیس SQLite
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    try {
      // مسیر ذخیره‌سازی دیتابیس را تعیین می‌کند
      final dbPath = await sqflite.getDatabasesPath();
      final file = File(p.join(dbPath, 'iranwash.db'));
      debugPrint('Database path: ${file.path}');

      // حذف کد مربوط به پاکسازی دیتابیس قدیمی در محیط توسعه
      // این کد باعث می‌شود دیتابیس در هر بار اجرا پاک شود
      /* 
      if (file.existsSync()) {
        debugPrint('Deleting old database for clean start...');
        file.deleteSync();
        debugPrint('Old database deleted successfully');
      }
      */

      // اطمینان از وجود دایرکتوری
      final dir = Directory(dbPath);
      if (!await dir.exists()) {
        debugPrint('Creating database directory...');
        await dir.create(recursive: true);
      }

      // اتصال به دیتابیس SQLite را برمی‌گرداند
      return NativeDatabase(file);
    } catch (e, stackTrace) {
      debugPrint('Error opening database connection: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  });
}
