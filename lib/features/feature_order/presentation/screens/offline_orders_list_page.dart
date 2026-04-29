import 'package:flutter/material.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/new_offline_order_datasource.dart';
import 'package:iranwash/locator.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';
import 'package:iranwash/features/feature_order/data/model/invoice_data.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:iranwash/common/recources/data_state.dart';
import 'package:iranwash/features/feature_order/data/api_provider/order_api_provider.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';

import 'package:persian_datetime_picker/persian_datetime_picker.dart';

import '../../../../common/widgets/custom_appbar2.dart';

class OfflineOrdersListPage extends StatefulWidget {
  static const routeName = "/offline-orders";

  const OfflineOrdersListPage({super.key});

  @override
  State<OfflineOrdersListPage> createState() => _OfflineOrdersListPageState();
}

class _OfflineOrdersListPageState extends State<OfflineOrdersListPage> {
  PrefsOperator prefsOperator = locator();

  final _dataSource = NewOfflineOrderDataSource(locator<AppDatabase>());
  final _connectivity = Connectivity();
  bool _isOnline = false;
  bool _isLoading = true;
  List<OfflineOrderInfo> _orders = [];
  List<OfflineOrderInfo> _unsyncedOrders = [];

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    _loadOrders();
  }

  Future<void> _checkConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    setState(() {
      _isOnline = result != ConnectivityResult.none;
    });

    // اضافه کردن لیسنر برای تغییرات وضعیت اتصال
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      setState(() {
        _isOnline = result != ConnectivityResult.none;
      });

      // اگر به اینترنت متصل شدیم و سفارش‌های همگام‌نشده داریم، پیام نمایش می‌دهیم
      if (_isOnline && _unsyncedOrders.isNotEmpty) {
        _showSyncDialog();
      }
    });
  }

  Future<void> _loadOrders() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final allOrders = await _dataSource.getAllOfflineOrders();
      final unsyncedOrders = await _dataSource.getUnsyncedOfflineOrders();

      setState(() {
        _orders = allOrders;
        _unsyncedOrders = unsyncedOrders;
        _isLoading = false;
      });

      // اگر به اینترنت متصل هستیم و سفارش‌های همگام‌نشده داریم، پیام نمایش می‌دهیم
      if (_isOnline && _unsyncedOrders.isNotEmpty) {
        _showSyncDialog();
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطا در بارگذاری سفارشات: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showSyncDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('همگام‌سازی سفارشات آفلاین' , style: TextStyle(fontSize: 18)),
            content: Text(
              'شما ${_unsyncedOrders.length} سفارش همگام‌نشده دارید. آیا می‌خواهید آنها را با سرور همگام کنید؟',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('بعداً' , style: TextStyle(fontSize: 16),),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _syncOrdersWithServer();
                },
                child: const Text('همگام‌سازی' , style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
    );
  }

  // این متد باید با API سرور ارتباط برقرار کند و سفارشات را ارسال کند
  Future<void> _syncOrdersWithServer() async {
    if (_unsyncedOrders.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('هیچ سفارش همگام‌نشده‌ای وجود ندارد'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // نمایش وضعیت شروع همگام‌سازی
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('فرآیند همگام‌سازی آغاز شد...'),
        backgroundColor: Colors.blue,
      ),
    );

    // آماده‌سازی مخزن سفارش و تامین‌کننده API
    final orderRepository = OrderRepository(OrderApiProvider(locator()));
    int successCount = 0;
    int failCount = 0;

    // مرتب‌سازی سفارشات از قدیم به جدید بر اساس id
    final sortedOrders = List<OfflineOrderInfo>.from(_unsyncedOrders)
      ..sort((a, b) => a.id.compareTo(b.id));

    // همگام‌سازی هر سفارش به صورت جداگانه
    for (var order in sortedOrders) {
      try {
        // تبدیل به JSON برای ارسال به سرور
        final Map<String, dynamic> orderJson = {
          "get_date": order.receiveDate,
          "latitude": order.latitude ?? "35.6892",
          "longitude": order.longitude ?? "51.3890",
          "pay_status": order.payStatus,
          "customer_id": null,
          "mobile1": order.customerMobile,
          "mobile2": order.customerMobile2,
          "area_id": order.areaId,
          "address": order.address,
          "customer_name": "${order.customerName} ${order.customerFamily}",
          "area_name": order.areaName,
          "shipping_cost": order.shippingCost,
          "discount": order.discount,
          "driver_name": prefsOperator.getUsername(),
          "total_price": order.finalPrice,
          "carpets":
              order.services.map((service) {
                final Map<String, dynamic> serviceMap = {
                  "id": service.serviceId,
                  "count": service.count,
                  "description": service.description,
                  "price": service.price,
                  "title": service.serviceName,
                };

                // اضافه کردن متراژ اگر موجود باشد
                if (service.meter != null && service.meter! > 0) {
                  serviceMap["meter"] = service.meter!;
                }

                return serviceMap;
              }).toList(),
        };

        // تبدیل به JSON string
        final jsonString = json.encode(orderJson);

        // ارسال سفارش به سرور
        final result = await orderRepository.submitOrder(jsonString);

        if (result is DataSuccess) {
          // آپدیت کردن سفارش آفلاین با اطلاعات سرور
          final orderResponse = result.data as OrderResponse;

          final success = await _dataSource.updateOrderWithServerResponse(
            order.id,
            orderResponse,
          );

          if (success) {
            successCount++;
          } else {
            // اگر آپدیت محلی ناموفق بود، حداقل علامت‌گذاری کنیم
            await _dataSource.markOrderAsSynced(order.id);
            successCount++;
          }
        } else {
          failCount++;
          // در کونسول خطا را چاپ می‌کنیم اما پروسه را متوقف نمی‌کنیم
        }
      } catch (e) {
        failCount++;
      }
    }

    // پس از اتمام همگام‌سازی، وضعیت را نمایش می‌دهیم
    if (successCount > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$successCount سفارش با موفقیت همگام‌سازی شد' +
                (failCount > 0 ? ' و $failCount سفارش با خطا مواجه شد' : ''),
          ),
          backgroundColor: failCount > 0 ? Colors.orange : Colors.green,
        ),
      );
    } else if (failCount > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('همگام‌سازی $failCount سفارش با خطا مواجه شد'),
          backgroundColor: Colors.red,
        ),
      );
    }

    // بارگذاری مجدد لیست سفارشات
    await _loadOrders();
  }

  // همگام‌سازی یک سفارش خاص
  Future<void> _syncSingleOrder(OfflineOrderInfo order) async {
    try {
      // نمایش لودینگ
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('در حال همگام‌سازی سفارش...'),
          backgroundColor: Colors.blue,
          duration: Duration(seconds: 1),
        ),
      );

      // Debug: بررسی مقدار requestId

      // تبدیل به JSON برای ارسال به سرور با ساختار مشابه OrderRequest
      final Map<String, dynamic> orderJson = {
        "get_date": order.receiveDate,
        "latitude":
            order.latitude ??
            "35.6892", // استفاده از مختصات واقعی یا مقدار پیش‌فرض
        "longitude":
            order.longitude ??
            "51.3890", // استفاده از مختصات واقعی یا مقدار پیش‌فرض
        "pay_status": order.payStatus,
        "customer_id": null, // در حالت آفلاین customer_id نداریم
        "mobile1": order.customerMobile,
        "mobile2": order.customerMobile2,
        "area_id": order.areaId,
        "address": order.address,
        // اطلاعات اضافی که در سفارش آفلاین داریم
        "customer_name": "${order.customerName} ${order.customerFamily}",
        "area_name": order.areaName,
        "shipping_cost": order.shippingCost,
        "discount": order.discount,
        "driver_name": prefsOperator.getUsername(),
        "total_price": order.finalPrice,
        // اضافه کردن request_id اگر موجود باشد
        if (order.requestId != null) "request_id": order.requestId,
        // لیست خدمات مطابق با ساختار carpets در OrderRequest
        "carpets":
            order.services.map((service) {
              final Map<String, dynamic> serviceMap = {
                "id": service.serviceId, // شناسه خدمت
                "count": service.count,
                "description": service.description,
                "price": service.price, // اطلاعات اضافی برای سرور
                "title": service.serviceName, // اطلاعات اضافی برای سرور
              };

              // اضافه کردن متراژ اگر موجود باشد
              if (service.meter != null && service.meter! > 0) {
                serviceMap["meter"] = service.meter!;
              }

              return serviceMap;
            }).toList(),
      };

      // تبدیل به JSON string
      final jsonString = json.encode(orderJson);

      // ارسال سفارش به سرور
      final orderRepository = OrderRepository(OrderApiProvider(locator()));
      final result = await orderRepository.submitOrder(jsonString);

      if (result is DataSuccess) {
        // اگر ارسال موفقیت‌آمیز بود، اطلاعات سرور را در دیتابیس محلی ذخیره می‌کنیم
        final orderResponse = result.data as OrderResponse;

        // آپدیت کردن سفارش آفلاین با اطلاعات سرور
        final success = await _dataSource.updateOrderWithServerResponse(
          order.id,
          orderResponse,
        );

        if (success) {
          // پیام موفقیت‌آمیز
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'سفارش با موفقیت همگام‌سازی شد - شماره سرور: ${orderResponse.id}',
              ),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          // اگر آپدیت محلی ناموفق بود، حداقل علامت‌گذاری کنیم
          await _dataSource.markOrderAsSynced(order.id);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'سفارش همگام‌سازی شد ولی خطا در ذخیره اطلاعات سرور',
              ),
              backgroundColor: Colors.orange,
            ),
          );
        }

        // بارگذاری مجدد لیست سفارشات
        await _loadOrders();
      } else if (result is DataFailedValidation) {
        // خطای اعتبارسنجی
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطا در اعتبارسنجی: ${result.error}'),
            backgroundColor: Colors.orange,
          ),
        );
      } else {
        // سایر خطاها
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطا در همگام‌سازی: ${result.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // خطای غیرمنتظره
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطا در همگام‌سازی سفارش: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // نمایش JSON در یک دیالوگ
  void _showJsonDialog(Map<String, dynamic> json) {
    final jsonString = const JsonEncoder.withIndent('  ').convert(json);

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('اطلاعات سفارش (JSON)'),
            content: Container(
              width: double.maxFinite,
              height: 400,
              child: SingleChildScrollView(
                child: SelectableText(
                  jsonString,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('بستن'),
              ),
              ElevatedButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: jsonString));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('JSON در کلیپ‌بورد کپی شد')),
                  );
                  Navigator.pop(context);
                },
                child: const Text('کپی'),
              ),
            ],
          ),
    );
  }

  // نمایش سفارشات به صورت لیست
  Widget _buildOrdersList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'هیچ سفارش آفلاینی وجود ندارد',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadOrders,
      child: ListView.builder(
        itemCount: _orders.length,
        padding: const EdgeInsets.only(
          right: 12,
          left: 12,
          top: 12,
          bottom: 70,
        ),
        itemBuilder: (context, index) {
          final order = _orders[index];
          return _buildOrderCard(order);
        },
      ),
    );
  }

  // ساخت کارت نمایش سفارش
  Widget _buildOrderCard(OfflineOrderInfo order) {
    // تاریخ و زمان ایجاد سفارش به فرمت مناسب
    String formattedDate = '';
    try {
      final datetime = DateTime.parse(order.createdAt);
      formattedDate = DateFormat('yyyy/MM/dd - HH:mm').format(datetime);
    } catch (_) {
      formattedDate = order.createdAt;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // سربرگ کارت
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.serverOrderId != null
                      ? 'سفارش #${order.serverOrderId}'
                      : 'سفارش #',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color:
                        order.isSynced ? Colors.green[50] : Colors.orange[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: order.isSynced ? Colors.green : Colors.orange,
                    ),
                  ),
                  child: Text(
                    order.isSynced ? 'همگام‌شده' : 'همگام‌نشده',
                    style: TextStyle(
                      fontSize: 12,
                      color:
                          order.isSynced
                              ? Colors.green[700]
                              : Colors.orange[700],
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),

            // مشخصات مشتری
            Row(
              children: [
                const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${order.customerName} ${order.customerFamily}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      order.customerMobile,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // آدرس
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${order.areaName} - ${order.address}',
                    style: const TextStyle(fontSize: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // تاریخ دریافت
            Row(
              children: [
                const Icon(
                  Icons.date_range_outlined,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Text(
                  'تاریخ دریافت: ${order.receiveDate}',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // خدمات سفارش داده شده
            if (order.services.isNotEmpty) ...[
              const Divider(),
              const Text(
                'خدمات سفارش داده شده:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              for (var service in order.services)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          service.meter != null && service.meter! > 0
                              ? '${service.meter} متر ${service.serviceName} × ${service.count}'
                              : '${service.serviceName} × ${service.count}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      Text(
                        service.meter != null && service.meter! > 0
                            ? '${UtilFunctions.formatPrice(service.meter! * service.price * service.count)} ریال'
                            : '${UtilFunctions.formatPrice(service.price * service.count)} ریال',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
            ],

            // مجموع قیمت
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'مجموع:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${UtilFunctions.formatPrice(order.finalPrice)} ریال',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // دکمه‌های عملیات
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // دکمه پرینت
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.print, size: 16),
                    label: const Text('پرینت', style: TextStyle(fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () => _printOrder(order),
                  ),
                ),
                const SizedBox(width: 8),

                if (!order.isSynced && _isOnline)
                  // دکمه همگام‌سازی
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.sync, size: 16),
                      label: const Text(
                        'همگام‌سازی',
                        style: TextStyle(fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: AppColors.primaryColor,
                      ),
                      onPressed: () {
                        // اینجا باید متد همگام‌سازی یک سفارش خاص فراخوانی شود
                        // فعلاً از _syncOrdersWithServer استفاده می‌کنیم
                        _syncSingleOrder(order);
                      },
                    ),
                  ),

                const SizedBox(width: 8),
                // دکمه حذف
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () {
                    _showDeleteConfirmation(order.id);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // نمایش دیالوگ تأیید حذف
  void _showDeleteConfirmation(int orderId) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('حذف سفارش'),
            content: const Text(
              'آیا از حذف این سفارش اطمینان دارید؟ این عملیات قابل بازگشت نیست.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('انصراف'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () async {
                  Navigator.pop(context);
                  await _deleteOrder(orderId);
                },
                child: const Text('حذف', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
    );
  }

  // حذف سفارش
  Future<void> _deleteOrder(int orderId) async {
    try {
      final success = await _dataSource.deleteOfflineOrder(orderId);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('سفارش با موفقیت حذف شد'),
            backgroundColor: Colors.green,
          ),
        );
        _loadOrders();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('خطا در حذف سفارش'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطا در حذف سفارش: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // نمایش پیش‌فاکتور
  void _printOrder(OfflineOrderInfo order) {
    try {
      // Debug: چاپ اطلاعات هزینه حمل و نقل

      // تبدیل به InvoiceData برای نمایش در صفحه فاکتور
      final invoiceData = InvoiceData(
        orderId: order.serverOrderId ?? 0,
        customerName: "${order.customerName} ${order.customerFamily}",
        driverName:
            (prefsOperator.getUsername() + " " + prefsOperator.getUserFamily()),
        customerAddress: order.areaName + " - " + order.address,
        customerPhone: order.customerMobile,
        receiveDate: order.receiveDate,
        deliveryDate: "---", // تاریخ تحویل برای سفارشات آفلاین وجود ندارد
        services:
            order.services.map((service) {
              return InvoiceServiceItem(
                serviceName: service.serviceName,
                description: service.description,
                count: service.count,
                unitPrice: service.price,
                total:
                    service.meter != null && service.meter! > 0
                        ? service.meter! * service.price * service.count
                        : service.price * service.count,
                meter: service.meter,
              );
            }).toList(),
        servicesTotal: order.totalServicesPrice,
        shippingCost: order.finalTransPrice,
        discount: order.discount,
        totalAmount: order.finalPrice,
      );

      // رفتن به صفحه فاکتور با تنظیم پرچم پیش‌فاکتور
      Navigator.pushNamed(
        context,
        '/invoice',
        arguments: {'invoiceData': invoiceData, 'isPreInvoice': true},
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطا در آماده‌سازی پیش‌فاکتور: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar2('سفارشات آفلاین'),
      body: Stack(
        children: [
          _buildOrdersList(),
          if (!_isOnline)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                color: Colors.red,
                child: const Center(
                  child: Text(
                    'شما آفلاین هستید',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // هدایت به صفحه افزودن سفارش آفلاین
          Navigator.pushNamed(
            context,
            '/add-order-offline',
          ).then((_) => _loadOrders());
        },
        backgroundColor: AppColors.primaryColor,
        icon: Icon(Icons.add, color: AppColors.white),
        label: Text(
          'سفارش جدید',
          style: TextStyle(fontSize: 18, color: AppColors.white),
        ),
      ),
    );
  }

  String _getPersianFormattedDate() {
    final now = DateTime.now();
    final jalaliDate = Jalali.fromDateTime(now);
    return '${jalaliDate.year}/${jalaliDate.month.toString().padLeft(2, '0')}/${jalaliDate.day.toString().padLeft(2, '0')}';
  }
}
