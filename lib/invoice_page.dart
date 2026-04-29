import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_order/data/model/invoice_data.dart';
import 'package:iranwash/features/feature_setting/presentation/print_home.dart';
import 'package:iranwash/locator.dart';
import 'package:iranwash/util.dart';
import 'package:intl/intl.dart' as intl;
import 'package:persian_datetime_picker/persian_datetime_picker.dart';

class InvoicePage extends StatefulWidget {
  static const routeName = "/invoice";
  final InvoiceData? invoiceData;
  final bool isPreInvoice;

  const InvoicePage({super.key, this.invoiceData, this.isPreInvoice = false});

  @override
  State<InvoicePage> createState() => _InvoicePageState();
}

class _InvoicePageState extends State<InvoicePage> {
  final GlobalKey _globalKey = GlobalKey();
  static const platform = MethodChannel('ir.iranwash.app.iranwash');
  bool _isLoading = false;
  String? _printerAddress;
  String? _printerName;
  final PrefsOperator _prefsOperator = locator();

  // Formatter for currency
  final currencyFormatter = intl.NumberFormat("#.###", "fa_IR");

  @override
  void initState() {
    super.initState();
    _loadPrinterInfo();
  }

  void _loadPrinterInfo() {
    _printerAddress = _prefsOperator.getPrinterAddress();
    _printerName = _prefsOperator.getPrinterName();
  }

  String formatCurrency(int amount) {
    return UtilFunctions.formatPrice(amount);
  }

  Future<void> _printInvoice() async {
    if (_printerAddress == null) {
      _showNoPrinterDialog();
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // شروع اندازه‌گیری زمان
    final stopwatch = Stopwatch()..start();

    // Check Bluetooth permissions first
    bool hasPermission = await checkBluetoothPermissions(context);

    if (!hasPermission) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اجازه دسترسی به بلوتوث داده نشده است')),
      );
      return;
    }

    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // نمایش پیام آماده‌سازی تصویر
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('در حال آماده‌سازی تصویر برای چاپ...'),
            duration: Duration(seconds: 2),
          ),
        );
      }

      // تست کانکشن پرینتر قبل از چاپ
      // بررسی ساده کانکشن
      try {
        // اول سعی می‌کنیم تست کانکشن را اجرا کنیم
        await platform.invokeMethod('testConnection', {
          'address': _printerAddress,
        });
      } catch (e) {
        // اگر تست کانکشن کار نکرد، مستقیم به چاپ می‌رویم
      }

      final boundary =
          _globalKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary;

      // افزایش pixelRatio برای کیفیت بهتر چاپ
      final ui.Image image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();

      // فشرده‌سازی بیشتر تصویر برای کاهش حجم
      final compressedBytes = await _compressImage(pngBytes);

      // محاسبه درصد کاهش حجم
      final compressionRatio =
          ((pngBytes.length - compressedBytes.length) / pngBytes.length * 100)
              .round();

      await platform.invokeMethod('printBitmap', {
        'address': _printerAddress,
        'imageBytes': compressedBytes,
      });

      // پایان اندازه‌گیری زمان
      stopwatch.stop();
      final printTime = stopwatch.elapsedMilliseconds / 1000;

      // انتظار اضافی برای اطمینان از تکمیل چاپ
      await Future.delayed(const Duration(milliseconds: 500));

      /*if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'داده‌ها به پرینتر ارسال شد (زمان: ${printTime.toStringAsFixed(1)}s، کاهش حجم: $compressionRatio%)\nلطفاً منتظر تکمیل چاپ باشید...',
            ),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 5),
          ),
        );
      }*/
    } catch (e, stackTrace) {
      stopwatch.stop();

      String errorMessage = 'خطا در چاپ: ';
      if (e.toString().contains('Socket disconnected') ||
          e.toString().contains('connection')) {
        errorMessage += 'اتصال با پرینتر قطع شد. لطفاً دوباره تلاش کنید.';
      } else if (e.toString().contains('PRINT_ERROR')) {
        errorMessage += 'خطا در پردازش تصویر. لطفاً دوباره تلاش کنید.';
      } else {
        errorMessage += e.toString();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 6),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // تابع فشرده‌سازی تصویر برای کاهش حجم
  Future<Uint8List> _compressImage(Uint8List imageBytes) async {
    try {
      // تبدیل به Bitmap با حفظ نسبت ابعاد
      final ui.Codec codec = await ui.instantiateImageCodec(
        imageBytes,
        targetWidth: 576, // عرض استاندارد برای پرینتر 8 سانتی
        targetHeight: null, // اجازه می‌دهیم ارتفاع خودکار محاسبه شود
      );
      final ui.FrameInfo frameInfo = await codec.getNextFrame();
      final ui.Image resizedImage = frameInfo.image;

      // تبدیل مجدد به ByteData با کیفیت بالا
      final ByteData? compressedData = await resizedImage.toByteData(
        format: ui.ImageByteFormat.png,
      );

      return compressedData!.buffer.asUint8List();
    } catch (e) {
      print("Image compression failed: $e");
      // در صورت خطا، تصویر اصلی را برگردان
      return imageBytes;
    }
  }

  void _showNoPrinterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'پرینتر پیدا نشد',
            style: TextStyle(fontFamily: 'iranYekan'),
          ),
          content: const Text(
            'لطفا ابتدا یک پرینتر را از قسمت تنظیمات انتخاب کنید.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('بستن', style: TextStyle(fontSize: 16)),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text(
                'تنظیمات پرینتر',
                style: TextStyle(fontSize: 16),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          (widget.isPreInvoice &&
                  (widget.invoiceData?.orderId == null ||
                      widget.invoiceData!.orderId == 0))
              ? "پیش‌نمایش پیش‌فاکتور"
              : "پیش‌نمایش فاکتور",
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          if (_printerName != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.print, size: 18),
                  const SizedBox(width: 4),
                  Text(_printerName!, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Container(
                color: Colors.white,
                width: 750,
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    // Header
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          // Logo and Title Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Logo
                              Image.asset(
                                'assets/images/iranwashLogo.png',
                                height: 60,
                                width: 60,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 16),
                              // Title
                              const Expanded(
                                child: Text(
                                  'قالیشویی صنعتی تمام اتوماتیک ایران',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Rest of the header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'تلفن: 9999 3333 056 \n 6666 3333 056',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  if (widget.isPreInvoice &&
                                      (widget.invoiceData?.orderId == null ||
                                          widget.invoiceData!.orderId == 0))
                                    Container(
                                      margin: const EdgeInsets.only(top: 8),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.red),
                                        borderRadius: BorderRadius.circular(4),
                                        color: Colors.red.shade50,
                                      ),
                                      child: const Text(
                                        'پیش فاکتور',
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              // نمایش شماره فاکتور فقط اگر serverOrderId موجود باشد
                              if (widget.invoiceData?.orderId != null &&
                                  widget.invoiceData!.orderId > 0)
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey.shade400,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'شماره فاکتور: ${widget.invoiceData!.orderId}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'تاریخ صدور: ${_getPersianFormattedDate()}',
                                        style: const TextStyle(fontSize: 15),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(thickness: 2, height: 16),

                    // Customer Info Section
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoRow(
                                  'نام مشتری:',
                                  widget.invoiceData?.customerName ?? '---',
                                ),
                              ),
                              Container(
                                width: 1.2,
                                height: 28,
                                color: Colors.grey.shade400,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                              ),
                              Expanded(
                                child: _buildInfoRow(
                                  'شماره تماس:',
                                  widget.invoiceData?.customerPhone ?? '---',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoRow(
                                  'تاریخ دریافت:',
                                  widget.invoiceData?.receiveDate ?? '---',
                                ),
                              ),
                              Container(
                                width: 1.2,
                                height: 28,
                                color: Colors.grey.shade400,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                              ),
                              Expanded(
                                child: _buildInfoRow(
                                  'تحویل گیرنده:',
                                  widget.invoiceData?.driverName ?? '---',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          _buildInfoRow(
                            'آدرس:',
                            widget.invoiceData?.customerAddress ?? '---',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Services Table Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(8),
                        ),
                      ),
                      child: Row(
                        children: const [
                          Expanded(
                            flex: 1,
                            child: Text(
                              'ردیف',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 4,
                            child: Text(
                              'شرح خدمات',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'تعداد',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'قیمت واحد\n (ریال)',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              'قیمت کل \n(ریال)',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Services Listing
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(8),
                        ),
                      ),
                      child: _buildServiceItems(),
                    ),
                    const SizedBox(height: 4),

                    // Summary Section
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          _buildSummaryRow(
                            'جمع هزینه خدمات:',
                            widget.invoiceData?.servicesTotal ?? 0,
                            false,
                          ),
                          const SizedBox(height: 6),
                          _buildSummaryRow(
                            'هزینه حمل و نقل:',
                            widget.invoiceData?.shippingCost ?? 0,
                            false,
                          ),
                          const SizedBox(height: 6),
                          _buildSummaryRow(
                            'تخفیف:',
                            widget.invoiceData?.discount ?? 0,
                            true,
                          ),
                          const Divider(thickness: 1, height: 12),
                          _buildSummaryRow(
                            'مبلغ قابل پرداخت:',
                            widget.invoiceData?.totalAmount ?? 0,
                            false,
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 3),

                    // Footer
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: const [
                          Text(
                            'با تشکر از اعتماد شما',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            ' ارائه دهنده انواع خدمات شستشوی فرش و موکت',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'در قالی پوسیده امکان پارگی وجود دارد',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'www.iranwash.ir',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 2),
                          Text(
                            'پبج اینستاگرام : ghalishooi.iran',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _printInvoice,
                  icon:
                      _isLoading
                          ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                          : Icon(Icons.print, color: AppColors.white),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    backgroundColor: AppColors.primaryColor,
                  ),
                  label: Text(
                    _isLoading ? "در حال چاپ..." : "چاپ فاکتور",
                    style: TextStyle(fontSize: 18, color: AppColors.white),
                  ),
                ),
                const SizedBox(width: 16),
                if (_printerAddress == null)
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, PrinterHomePage.routeName);
                    },
                    icon: const Icon(Icons.settings),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    label: const Text(
                      "تنظیم پرینتر",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(width: 4),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
      ],
    );
  }

  Widget _buildServiceItems() {
    if (widget.invoiceData == null || widget.invoiceData!.services.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(12),
        alignment: Alignment.center,
        child: const Text(
          'هیچ خدمتی برای نمایش وجود ندارد',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return Column(
      children: [
        for (int i = 0; i < widget.invoiceData!.services.length; i++)
          _buildServiceRow(i + 1, widget.invoiceData!.services[i]),
      ],
    );
  }

  Widget _buildServiceRow(int index, InvoiceServiceItem service) {
    final bool isEven = index % 2 == 0;
    final bgColor = isEven ? Colors.grey.shade50 : Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
            width: index == widget.invoiceData!.services.length ? 0 : 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Index
          Expanded(
            flex: 1,
            child: Text(
              index.toString(),
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
          // Service Description
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.serviceName,
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
                if (service.meter != null && service.meter! > 0)
                  Text(
                    'متراژ: ${service.meter} متر',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          // Count
          Expanded(
            flex: 1,
            child: Text(
              service.count.toString(),
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
          // Unit Price
          Expanded(
            flex: 2,
            child: Text(
              formatCurrency(service.unitPrice),
              style: const TextStyle(fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
          // Total Price
          Expanded(
            flex: 3,
            child: Text(
              formatCurrency(service.total),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    int value,
    bool isDeduction, {
    bool isTotal = false,
  }) {
    TextStyle labelStyle =
        isTotal
            ? const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)
            : const TextStyle(fontSize: 14);

    TextStyle valueStyle =
        isTotal
            ? const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)
            : const TextStyle(fontSize: 14);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(
          '${isDeduction && value > 0 ? "- " : ""}${formatCurrency(value)} ریال',
          style: valueStyle,
        ),
      ],
    );
  }

  // تبدیل تاریخ به فرمت فارسی
  String _getPersianFormattedDate() {
    final now = DateTime.now();
    final jalaliDate = Jalali.fromDateTime(now);
    return '${jalaliDate.year}/${jalaliDate.month.toString().padLeft(2, '0')}/${jalaliDate.day.toString().padLeft(2, '0')}';
  }
}
