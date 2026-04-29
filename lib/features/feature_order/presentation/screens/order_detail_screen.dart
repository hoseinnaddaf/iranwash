import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_order/data/model/order_detail_model.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_state.dart';
import 'package:iranwash/locator.dart';
import 'package:flutter/services.dart';

import '../../../../common/widgets/custom_appbar2.dart';

class OrderDetailScreen extends StatefulWidget {
  static const routeName = "/order-detail";
  final int orderId;

  const OrderDetailScreen({Key? key, required this.orderId}) : super(key: key);

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  late final OrderDetailCubit _cubit;
  final _utilFunctions = UtilFunctions();

  @override
  void initState() {
    super.initState();
    _cubit = OrderDetailCubit(locator());
    _loadOrderDetail();
  }

  void _loadOrderDetail() {
    _cubit.getOrderDetail(widget.orderId);
  }

  // Method to open navigation apps using MethodChannel
  Future<void> _openNavigation(OrderDetailModel orderDetail) async {
    if (!mounted) return;

    // Check if we have coordinates
    if (orderDetail.latitude != null && orderDetail.longitude != null) {
      try {
        const platform = MethodChannel('ir.iranwash.app.iranwash');
        await platform.invokeMethod('openNavigationWithChooser', {
          'latitude': orderDetail.latitude,
          'longitude': orderDetail.longitude,
        });
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('خطا در باز کردن نرم افزار مسیریابی: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } else if (orderDetail.address != null &&
        orderDetail.address!.isNotEmpty &&
        orderDetail.address != "نامشخص") {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('فقط مختصات جغرافیایی برای مسیریابی پشتیبانی می‌شود'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('مختصات جغرافیایی برای مسیریابی در دسترس نیست'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: CustomAppbar2("جزئیات سفارش #${widget.orderId}"),
        body: BlocConsumer<OrderDetailCubit, OrderDetailState>(
          listener: (context, state) {
            if (state.orderDetailDataStatus is OrderDetailDataError) {
              final error =
                  (state.orderDetailDataStatus as OrderDetailDataError).error;
              _utilFunctions.showCustomErrorAlertDialog(context, [error]);
            }
          },
          builder: (context, state) {
            if (state.orderDetailDataStatus is OrderDetailDataLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.orderDetailDataStatus
                is OrderDetailDataCompleted) {
              final orderDetail =
                  (state.orderDetailDataStatus as OrderDetailDataCompleted)
                      .response;
              return _buildOrderDetailContent(orderDetail);
            } else if (state.orderDetailDataStatus is OrderDetailDataError) {
              final errorState =
                  state.orderDetailDataStatus as OrderDetailDataError;

              if (errorState.error.contains("نیاز به اتصال اینترنت")) {
                return _buildOfflineErrorView(errorState.error);
              }

              return _buildErrorView(errorState.error);
            }

            return const Center(
              child: Text("برای مشاهده جزئیات، لطفا منتظر بمانید..."),
            );
          },
        ),
      ),
    );
  }

  Widget _buildOfflineErrorView(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wifi_off, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              error,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontFamily: 'iranYekan',
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh),
            label: const Text("تلاش مجدد"),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: _loadOrderDetail,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              error,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontFamily: 'iranYekan',
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh),
            label: const Text("تلاش مجدد"),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: _loadOrderDetail,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetailContent(OrderDetailModel orderDetail) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // کارت اطلاعات اصلی سفارش
          _buildMainInfoCard(orderDetail),

          const SizedBox(height: 16),

          // کارت اطلاعات تماس و آدرس
          _buildContactInfoCard(orderDetail),

          const SizedBox(height: 16),

          // کارت خدمت ها
          _buildCarpetsCard(orderDetail),

          const SizedBox(height: 16),

          // کارت اطلاعات مالی
          _buildFinancialInfoCard(orderDetail),
        ],
      ),
    );
  }

  Widget _buildMainInfoCard(OrderDetailModel orderDetail) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.primaryColor),
                const SizedBox(width: 8),
                const Text(
                  "اطلاعات سفارش",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'iranYekan',
                  ),
                ),
                const Spacer(),
                if (orderDetail.status != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColorLight,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      orderDetail.status?.name ?? "نامشخص",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        fontFamily: 'iranYekan',
                      ),
                    ),
                  ),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow(
              "شماره سفارش:",
              orderDetail.id?.toString() ?? "نامشخص",
            ),
            _buildInfoRow("مشتری:", orderDetail.customer ?? "نامشخص"),
            _buildInfoRow("تاریخ دریافت:", orderDetail.getDate ?? "نامشخص"),
            _buildInfoRow("تاریخ تحویل:", orderDetail.backDate ?? "نامشخص"),
            _buildInfoRow("راننده دریافت:", orderDetail.inDriver ?? "نامشخص"),
            _buildInfoRow("راننده تحویل:", orderDetail.outDriver ?? "نامشخص"),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfoCard(OrderDetailModel orderDetail) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.contact_phone, color: AppColors.primaryColor),
                const SizedBox(width: 8),
                const Text(
                  "اطلاعات تماس",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'iranYekan',
                  ),
                ),
                const Spacer(),
                // Navigation button
                if ((orderDetail.latitude != null &&
                        orderDetail.longitude != null) ||
                    (orderDetail.address != null &&
                        orderDetail.address!.isNotEmpty &&
                        orderDetail.address != "نامشخص"))
                  ElevatedButton.icon(
                    onPressed: () => _openNavigation(orderDetail),
                    icon: Icon(Icons.navigation, size: 16),
                    label: Text(
                      'مسیریابی',
                      style: TextStyle(fontSize: 12, fontFamily: 'iranYekan'),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      minimumSize: Size(0, 32),
                    ),
                  ),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow("موبایل:", orderDetail.mobile ?? "نامشخص"),
            _buildInfoRow("منطقه:", orderDetail.area?.name ?? "نامشخص"),
            _buildInfoRow("آدرس:", orderDetail.address ?? "نامشخص"),
          ],
        ),
      ),
    );
  }

  Widget _buildCarpetsCard(OrderDetailModel orderDetail) {
    final carpets = orderDetail.carpets ?? [];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.design_services, color: AppColors.primaryColor),
                const SizedBox(width: 8),
                const Text(
                  "قالی‌ها",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'iranYekan',
                  ),
                ),
                const Spacer(),
                Text(
                  "${carpets.length} عدد",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    fontFamily: 'iranYekan',
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            if (carpets.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "هیچ خدمتی ثبت نشده است",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontFamily: 'iranYekan',
                    ),
                  ),
                ),
              )
            else
              ...carpets.map((carpet) => _buildCarpetItem(carpet)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildCarpetItem(Carpet carpet) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "شناسه: ${carpet.id ?? 'نامشخص'}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  fontFamily: 'iranYekan',
                ),
              ),
              Text(
                "تعداد: ${carpet.counts ?? 0} عدد",
                style: const TextStyle(fontSize: 14, fontFamily: 'iranYekan'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "نام: ${carpet.name} ",
            style: const TextStyle(fontSize: 14, fontFamily: 'iranYekan'),
          ),

          if (carpet.showMeter != null && carpet.showMeter == true)
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Text(
                "متراژ: ${carpet.meter ?? 0} متر",
                style: const TextStyle(fontSize: 14, fontFamily: 'iranYekan'),
              ),
            ),

          Text(
            "قیمت واحد: ${UtilFunctions.formatPrice(carpet.price ?? 0)} ریال",
            style: const TextStyle(fontSize: 14, fontFamily: 'iranYekan'),
          ),

          const Divider(height: 16),
          Text(
            "قیمت کل: ${UtilFunctions.formatPrice(carpet.sumPrice ?? 0)} ریال",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: AppColors.primaryColor,
              fontFamily: 'iranYekan',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialInfoCard(OrderDetailModel orderDetail) {
    final bool isPaid = orderDetail.payStatus ?? false;
    final int price = orderDetail.price ?? 0;
    final int payPrice = orderDetail.payPrice ?? 0;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.account_balance_wallet,
                  color: AppColors.primaryColor,
                ),
                const SizedBox(width: 8),
                const Text(
                  "اطلاعات مالی",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'iranYekan',
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isPaid ? Colors.green.shade100 : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    isPaid ? "پرداخت شده" : "پرداخت نشده",
                    style: TextStyle(
                      color:
                          isPaid ? Colors.green.shade700 : Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      fontFamily: 'iranYekan',
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow(
              "مبلغ کل:",
              "${UtilFunctions.formatPrice(price)} ریال",
              valueColor: AppColors.primaryColor,
              valueFontWeight: FontWeight.bold,
            ),
            _buildInfoRow(
              "مبلغ پرداختی:",
              "${UtilFunctions.formatPrice(payPrice)} ریال",
              valueColor: Colors.green.shade700,
              valueFontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    String label,
    String value, {
    Color? valueColor,
    FontWeight? valueFontWeight,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
              fontFamily: 'iranYekan',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: valueColor,
                fontWeight: valueFontWeight ?? FontWeight.normal,
                fontFamily: 'iranYekan',
              ),
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}
