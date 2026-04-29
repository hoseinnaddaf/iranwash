import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/features/feature_order/data/model/invoice_data.dart';
import 'package:iranwash/invoice_page.dart';
import 'package:iranwash/locator.dart';
import 'package:iranwash/util.dart';

class PrinterHomePage extends StatefulWidget {
  static const routeName = "/printer-settings";
  const PrinterHomePage({super.key});

  @override
  State<PrinterHomePage> createState() => _PrinterHomePageState();
}

class _PrinterHomePageState extends State<PrinterHomePage> {
  static const platform = MethodChannel('ir.iranwash.app.iranwash');
  List<Map<String, String>> devices = [];
  String? selectedAddress;
  String? selectedName;
  bool isLoading = true;
  final PrefsOperator _prefsOperator = locator();

  @override
  void initState() {
    super.initState();
    _initPrinterSettings();
  }

  Future<void> _initPrinterSettings() async {
    setState(() {
      isLoading = true;
    });

    // Load saved printer settings
    final savedAddress = _prefsOperator.getPrinterAddress();
    final savedName = _prefsOperator.getPrinterName();

    if (savedAddress != null) {
      setState(() {
        selectedAddress = savedAddress;
        selectedName = savedName;
      });
    }

    // Check permission and load bonded devices
    final hasPermission = await checkBluetoothPermissions(context);
    if (hasPermission) {
      await _loadBondedDevices();
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _loadBondedDevices() async {
    try {
      final List<dynamic> result = await platform.invokeMethod(
        'getBondedDevices',
      );
      setState(() {
        devices =
            result.cast<Map>().map((e) => Map<String, String>.from(e)).toList();
      });
    } on PlatformException catch (e) {
      print("Failed to get devices: '${e.message}'");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطا در دریافت لیست دستگاه‌ها: ${e.message}')),
      );
    }
  }

  Future<void> _testPrint() async {
    if (selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لطفا ابتدا یک پرینتر انتخاب کنید')),
      );
      return;
    }

    try {
      await platform.invokeMethod('printText', {
        'address': selectedAddress,
        'text':
            'تست چاپگر قالیشویی ایران\n===========================\nپرینتر با موفقیت تنظیم شد!\n\n\n',
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('چاپ تست با موفقیت انجام شد!')),
      );
    } on PlatformException catch (e) {
      print("Error printing: ${e.message}");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('خطا در چاپ: ${e.message}')));
    }
  }

  Future<void> _savePrinterSettings() async {
    if (selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لطفا ابتدا یک پرینتر انتخاب کنید')),
      );
      return;
    }

    try {
      await _prefsOperator.savePrinterAddress(selectedAddress!);
      if (selectedName != null) {
        await _prefsOperator.savePrinterName(selectedName!);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تنظیمات پرینتر با موفقیت ذخیره شد')),
      );
    } catch (e) {
      print("Error saving printer settings: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('خطا در ذخیره تنظیمات: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar('تنظیمات پرینتر'),
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.blue),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'لطفا یک پرینتر بلوتوث را از لیست زیر انتخاب کنید:',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.refresh),
                          onPressed: _loadBondedDevices,
                          tooltip: 'بروزرسانی لیست',
                        ),
                      ],
                    ),
                  ),

                  // Display currently selected printer if any
                  if (selectedAddress != null)
                    Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.green),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'پرینتر انتخاب شده: ${selectedName ?? 'نامشخص'}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  selectedAddress!,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Devices list
                  Expanded(
                    child:
                        devices.isEmpty
                            ? Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.bluetooth_disabled,
                                    size: 48,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    'هیچ دستگاه بلوتوثی یافت نشد',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  ElevatedButton.icon(
                                    onPressed: _loadBondedDevices,
                                    icon: const Icon(Icons.refresh),
                                    label: const Text('جستجوی مجدد'),
                                  ),
                                ],
                              ),
                            )
                            : ListView.builder(
                              itemCount: devices.length,
                              itemBuilder: (context, index) {
                                final device = devices[index];
                                final deviceName =
                                    device['name'] ?? 'دستگاه ناشناس';
                                final deviceAddress = device['address'] ?? '';
                                final isSelected =
                                    selectedAddress == deviceAddress;

                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 4,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    side: BorderSide(
                                      color:
                                          isSelected
                                              ? AppColors.primaryColor
                                              : Colors.transparent,
                                      width: isSelected ? 2 : 0,
                                    ),
                                  ),
                                  child: ListTile(
                                    leading: Icon(
                                      Icons.print,
                                      color:
                                          isSelected
                                              ? AppColors.primaryColor
                                              : Colors.grey,
                                    ),
                                    title: Text(deviceName),
                                    subtitle: Text(deviceAddress),
                                    selected: isSelected,
                                    onTap: () {
                                      setState(() {
                                        selectedAddress = deviceAddress;
                                        selectedName = deviceName;
                                      });
                                    },
                                    trailing:
                                        isSelected
                                            ? Icon(
                                              Icons.check_circle,
                                              color: AppColors.primaryColor,
                                            )
                                            : null,
                                  ),
                                );
                              },
                            ),
                  ),

                  // Bottom buttons
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _testPrint,
                            icon: const Icon(Icons.print),
                            label: const Text(
                              'چاپ تست',
                              style: TextStyle(fontSize: 14),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _savePrinterSettings,
                            icon: const Icon(Icons.save),
                            label: const Text(
                              'ذخیره تنظیمات',
                              style: TextStyle(fontSize: 14),
                            ),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                AppColors.primaryColor,
                              ),
                              foregroundColor: MaterialStateProperty.all(
                                Colors.white,
                              ),
                              padding: MaterialStateProperty.all(
                                const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Print invoice button
                  if (selectedAddress != null)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: 16,
                        left: 16,
                        right: 16,
                      ),
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // Create a sample invoice for preview
                          final sampleInvoice = InvoiceData(
                            orderId: 0,
                            customerName: 'نمونه',
                            driverName: 'کاربر سیستم',
                            customerAddress: 'آدرس تستی برای نمایش',
                            customerPhone: '09123456789',
                            receiveDate: '1402/01/01',
                            deliveryDate: '1402/01/05',
                            services: [
                              InvoiceServiceItem(
                                serviceName: 'شستشوی فرش',
                                description: 'نمونه توضیحات',
                                count: 2,
                                unitPrice: 100000,
                                total: 200000,
                                meter: 15, // نمونه متراژ
                              ),
                              InvoiceServiceItem(
                                serviceName: 'شستشوی موکت',
                                description: 'خدمات ویژه',
                                count: 1,
                                unitPrice: 80000,
                                total: 80000,
                                meter: null,
                              ),
                            ],
                            servicesTotal: 280000,
                            shippingCost: 20000,
                            discount: 30000,
                            totalAmount: 270000,
                          );

                          Navigator.pushNamed(
                            context,
                            InvoicePage.routeName,
                            arguments: sampleInvoice,
                          );
                        },
                        icon: const Icon(Icons.receipt),
                        label: const Text(
                          'نمایش پیش‌نویس فاکتور',
                          style: TextStyle(fontSize: 14),
                        ),

                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 24,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
    );
  }
}
