import 'package:flutter/material.dart';
import 'package:iranwash/common/widgets/homeDrawer.dart';
import 'package:iranwash/common/widgets/location_permission_dialog.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/config/my_theme.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/features/feature_customer/data/local_datasource/customer_local_datasource.dart';
import 'package:iranwash/features/feature_customer/presentation/screens/customer_list_page.dart';
import 'package:iranwash/features/feature_home/presentaion/widgets/home_tile.dart';
import 'package:iranwash/features/feature_order/presentation/screens/add_order_offline_page.dart';
import 'package:iranwash/features/feature_order/presentation/screens/add_order_page.dart';
import 'package:iranwash/features/feature_order/presentation/screens/offline_orders_list_page.dart';
import 'package:iranwash/features/feature_order/presentation/screens/order_list_page.dart';
import 'package:iranwash/features/feature_request/presentaion/screens/request_list_page.dart';
import 'package:iranwash/features/feature_setting/presentation/print_home.dart';
import 'package:iranwash/locator.dart';
import '../../../feature_order/presentation/screens/order_ready_list_page.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = "/home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _localDataInfo = "اطلاعات محلی: نامشخص";
  bool _isLoading = false;

  // بررسی وجود پرینتر تعریف شده
  void _checkPrinterSettings(BuildContext context, Function onContinue) {
    final prefsOperator = locator<PrefsOperator>();
    final printerAddress = prefsOperator.getPrinterAddress();

    if (printerAddress == null) {
      _showNoPrinterDialog(context, onContinue);
    } else {
      onContinue();
    }
  }

  // نمایش دیالوگ هشدار عدم تعریف پرینتر
  void _showNoPrinterDialog(BuildContext context, Function onContinue) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'پرینتر تعریف نشده',
            style: TextStyle(fontFamily: 'iranYekan'),
          ),
          content: const Text(
            'پرینتری برای چاپ فاکتور تعریف نشده است. می‌خواهید به تنظیمات پرینتر بروید یا بدون تعریف پرینتر ادامه دهید؟',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onContinue();
              },
              child: const Text('ادامه', style: TextStyle(fontSize: 14)),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text(
                'تنظیمات پرینتر',
                style: TextStyle(fontSize: 14),
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, PrinterHomePage.routeName);
              },
            ),
          ],
        );
      },
    );
  }

  // بررسی داده‌های محلی
  Future<void> _checkLocalData() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _localDataInfo = "در حال بررسی داده‌های محلی...";
    });

    try {
      final db = locator<AppDatabase>();
      final customerLocalDataSource = CustomerLocalDataSource(db);

      // بررسی تعداد مشتریان در دیتابیس محلی
      final customers = await customerLocalDataSource.watchAllCustomers().first;
      String info = "تعداد مشتریان در دیتابیس محلی: ${customers.length}\n";

      if (customers.isNotEmpty) {
        info +=
            "نمونه اولین مشتری: ID=${customers.first.id}, نام=${customers.first.fullName}\n";
      } else {
        info += "هیچ مشتری در دیتابیس محلی یافت نشد!\n";
      }

      // بررسی سایر جداول هم می‌تواند اینجا اضافه شود

      setState(() {
        _localDataInfo = info;
      });
    } catch (e) {
      setState(() {
        _localDataInfo = "خطا در بررسی داده‌های محلی: $e";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      drawer: Homedrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text(
          'قالیشویی ایران',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontFamily: 'iranYekan',
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          // دکمه تست داده‌های محلی
          /* IconButton(
            icon: Icon(Icons.storage),
            tooltip: 'بررسی داده‌های محلی',
            onPressed: _checkLocalData,
          ),*/
        ],
      ),
      body: Column(
        children: [
          // نمایش اطلاعات داده‌های محلی
          if (_localDataInfo != "اطلاعات محلی: نامشخص")
            Container(
              width: width,
              padding: EdgeInsets.all(8),
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.lightBlue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.lightBlue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'وضعیت داده‌های محلی',
                        style: TextStyle(
                          fontFamily: 'iranYekan',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      if (_isLoading)
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      IconButton(
                        icon: Icon(Icons.close, size: 16),
                        onPressed: () {
                          setState(() {
                            _localDataInfo = "اطلاعات محلی: نامشخص";
                          });
                        },
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _localDataInfo,
                      style: TextStyle(fontFamily: 'iranYekan', fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          Container(
            width: width,
            height: 132,
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.all(4),
            decoration: ShapeDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/home_banner.jpg"),
                fit: BoxFit.fill,
              ),
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1, color: Color(0x143658D8)),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: SizedBox(),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: EdgeInsets.all(4),
              children: [
                HomeTile(
                  context: context,
                  title: 'لیست درخواست ها',
                  icon: Icons.list_alt,
                  color: Colors.red,
                  onPress: () {
                    LocationPermissionDialog.show(
                      context,
                      onPermissionGranted: () {
                        Navigator.pushNamed(context, RequestListPage.routeName);
                      },
                    );
                  },
                ),
                HomeTile(
                  context: context,
                  title: 'فهرست مشتریان',
                  icon: Icons.people,
                  color: Colors.green,
                  onPress: () {
                    Navigator.pushNamed(context, CustomerListPage.routeName);
                  },
                ),

                HomeTile(
                  context: context,
                  title: 'لیست سفارشات',
                  icon: Icons.list_alt,
                  color: Colors.teal,
                  onPress: () {
                    LocationPermissionDialog.show(
                      context,
                      onPermissionGranted: () {
                        Navigator.pushNamed(context, OrderListPage.routeName);
                      },
                    );
                  },
                ),
                HomeTile(
                  context: context,
                  title: 'سفارشات آماده',
                  icon: Icons.check_circle,
                  color: Colors.indigo,
                  onPress: () {
                    LocationPermissionDialog.show(
                      context,
                      onPermissionGranted: () {
                        Navigator.pushNamed(
                          context,
                          OrdersReadyListPage.routeName,
                        );
                      },
                    );
                  },
                ),
                HomeTile(
                  context: context,
                  title: 'ثبت سفارش',
                  icon: Icons.shopping_cart,
                  color: Colors.red,
                  onPress: () {
                    _checkPrinterSettings(context, () {
                      LocationPermissionDialog.show(
                        context,
                        onPermissionGranted: () {
                          Navigator.pushNamed(
                            context,
                            AddOrderPage.routeName,
                            arguments: {'requestId': null},
                          );
                        },
                      );
                    });
                  },
                ),
                HomeTile(
                  context: context,
                  title: 'ثبت سفارش آفلاین',
                  icon: Icons.shopping_cart_outlined,
                  color: Colors.purple,
                  onPress: () {
                    _checkPrinterSettings(context, () {
                      LocationPermissionDialog.show(
                        context,
                        onPermissionGranted: () {
                          Navigator.pushNamed(
                            context,
                            AddOrderOfflinePage.routeName,
                          );
                        },
                      );
                    });
                  },
                ),
                HomeTile(
                  context: context,
                  title: 'سفارشات آفلاین',
                  icon: Icons.work_off_outlined,
                  color: Colors.orange,
                  onPress: () {
                    Navigator.pushNamed(
                      context,
                      OfflineOrdersListPage.routeName,
                    );
                  },
                ),
                HomeTile(
                  context: context,
                  title: 'تنظیمات پرینتر',
                  icon: Icons.print,
                  color: Colors.grey,
                  onPress: () {
                    Navigator.pushNamed(context, PrinterHomePage.routeName);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
