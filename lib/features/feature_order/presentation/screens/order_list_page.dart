import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/common/widgets/primary_button.dart';
import 'package:iranwash/common/widgets/secondary_button.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/location_helper.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository_offline.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order/order_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order/order_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order/order_state.dart';
import 'package:iranwash/locator.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';

class OrderListPage extends StatefulWidget {
  static const routeName = "/order-list";
  const OrderListPage({super.key});

  @override
  State<OrderListPage> createState() => _OrderListPageState();
}

class _OrderListPageState extends State<OrderListPage> {
  late final OrderCubit _cubit;
  final ScrollController _scrollController = ScrollController();
  int _pageNumber = 1;
  bool _hasMoreData = true;
  String? _selectedDate;
  String? _selectedCustomer;
  String? _orderId;
  List<Datum> _allOrders = [];
  bool _isOnline = true; // نشانگر وضعیت آنلاین/آفلاین
  bool _isSyncing = false; // نشانگر همگام‌سازی
  bool _isGettingLocation = false; // نشانگر دریافت اطلاعات مکانی

  // Location variables
  Map<String, dynamic>? _currentPosition;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _cubit = OrderCubit(locator());
    _initializeData();
    _checkConnection();
  }

  // Initialize data with location
  Future<void> _initializeData() async {
    // ابتدا موقعیت مکانی را دریافت می‌کنیم
    setState(() {
      _isGettingLocation = true;
    });

    try {
      await _getCurrentLocation();

      // اگر موقعیت دریافت شد، API call با location انجام می‌دهیم
      if (_currentPosition != null) {
        _cubit.getOrdersNew(
          _pageNumber,
          _orderId,
          _selectedDate,
          _selectedCustomer,
          latitude: _currentPosition?["latitude"].toString(),
          longitude: _currentPosition?["longitude"].toString(),
        );
      } else {
        // اگر موقعیت دریافت نشد، API call بدون location انجام می‌دهیم
        _cubit.getOrdersNew(
          _pageNumber,
          _orderId,
          _selectedDate,
          _selectedCustomer,
          latitude: null,
          longitude: null,
        );
      }
    } catch (e) {
      // در صورت خطا، API call بدون location انجام می‌دهیم
      _cubit.getOrdersNew(
        _pageNumber,
        _orderId,
        _selectedDate,
        _selectedCustomer,
        latitude: null,
        longitude: null,
      );
    } finally {
      setState(() {
        _isGettingLocation = false;
      });
    }
  }

  // دریافت موقعیت مکانی کاربر
  Future<void> _getCurrentLocation() async {
    try {
      Map<String, dynamic>? positionData =
          await LocationHelper.getCurrentPositionSmart();
      if (positionData != null) {
        setState(() {
          _currentPosition = positionData;
        });
      }
    } catch (e) {}
  }

  void _onScroll() {
    // کامنت کردن pagination فعلی
    /*
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (_hasMoreData) {
        _pageNumber++;
        _cubit.getOrdersNew(
          _pageNumber,
          _orderId,
          _selectedDate,
          _selectedCustomer,
          latitude: _currentPosition?["latitude"].toString(),
          longitude: _currentPosition?["longitude"].toString(),
        );
      }
    }
    */
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'فیلتر سفارش‌ها',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Order ID
                      TextFormField(
                        initialValue: _orderId,
                        decoration: const InputDecoration(
                          labelText: 'شناسه سفارش',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          _orderId = value.isEmpty ? null : value;
                        },
                      ),
                      const SizedBox(height: 16),
                      StatefulBuilder(
                        builder: (context, setStateBottomSheet) {
                          return InkWell(
                            onTap: () async {
                              final picked = await showPersianDatePicker(
                                context: context,
                                initialDate: Jalali.now(),
                                firstDate: Jalali(1390),
                                lastDate: Jalali(1415),
                              );
                              if (picked != null) {
                                // فرمت صحیح تاریخ: yyyy/mm/dd با صفر برای اعداد کمتر از 10
                                final formattedDate =
                                    "${picked.year.toString()}/"
                                    "${picked.month.toString().padLeft(2, '0')}/"
                                    "${picked.day.toString().padLeft(2, '0')}";

                                setState(() {
                                  _selectedDate = formattedDate;
                                });

                                setStateBottomSheet(() {
                                  // بروزرسانی فوری نمایش در bottomSheet
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _selectedDate ?? 'انتخاب تاریخ',
                                    style: TextStyle(
                                      color:
                                          _selectedDate == null
                                              ? Colors.grey
                                              : Colors.black,
                                    ),
                                  ),
                                  const Icon(Icons.calendar_today),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        initialValue: _selectedCustomer,
                        decoration: const InputDecoration(
                          labelText: 'نام مشتری',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          _selectedCustomer = value.isEmpty ? null : value;
                        },
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              buttonText: 'اعمال فیلتر',
                              onPress: () {
                                setState(() {
                                  _pageNumber = 1;
                                  _allOrders = [];
                                });

                                _cubit.getOrdersNew(
                                  _pageNumber,
                                  _orderId,
                                  _selectedDate,
                                  _selectedCustomer,
                                  latitude:
                                      _currentPosition?["latitude"].toString(),
                                  longitude:
                                      _currentPosition?["longitude"].toString(),
                                );

                                Navigator.pop(context);
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SecondaryButton(
                              buttonText: "پاک کردن فیلتر",
                              onPress: () {
                                setState(() {
                                  _orderId = null;
                                  _selectedDate = null;
                                  _selectedCustomer = null;
                                  _pageNumber = 1;
                                  _allOrders = [];
                                });
                                _cubit.getOrdersNew(
                                  1,
                                  null,
                                  null,
                                  null,
                                  latitude:
                                      _currentPosition?["latitude"].toString(),
                                  longitude:
                                      _currentPosition?["longitude"].toString(),
                                );
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }

  // Card view widget for an order
  Widget _buildOrderCard(Datum order, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    order.customer,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'iranYekan',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColorLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "سفارش #${order.id}",
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'iranYekan',
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 16),
            _buildInfoRow(
              Icons.location_on,
              'آدرس:',
              (order.area.name + " - " + order.address),
            ),
            _buildInfoRow(Icons.calendar_today, 'تاریخ دریافت:', order.getDate),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatusBadge(
                  order.payStatus ? 'پرداخت شده' : 'پرداخت نشده',
                  order.payStatus ? Colors.green : Colors.red,
                ),
                _buildStatusBadge(
                  ("وضعیت سفارش : " + order.status.name),
                  AppColors.subText,
                ),
              ],
            ),
            const SizedBox(height: 16),
            // دکمه مشاهده جزئیات سفارش
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.visibility, size: 18),
                  label: const Text(
                    'مشاهده جزئیات',
                    style: TextStyle(fontSize: 16),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primaryColor,
                  ),
                  onPressed: () {
                    // بررسی وضعیت اتصال
                    if (_isOnline) {
                      Navigator.pushNamed(
                        context,
                        '/order-detail',
                        arguments: order.id,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'برای مشاهده جزئیات سفارش نیاز به اتصال اینترنت است',
                          ),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build info rows in the card
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: AppColors.gray400),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.gray500,
              fontFamily: 'iranYekan',
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, fontFamily: 'iranYekan'),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build status badges
  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.bold,
          fontFamily: 'iranYekan',
        ),
      ),
    );
  }

  // بررسی وضعیت اتصال به اینترنت
  void _checkConnection() async {
    final networkInfo = locator<NetworkInfo>();

    // بررسی اولیه وضعیت اتصال
    _isOnline = await networkInfo.isConnected;
    if (mounted) setState(() {});

    // شنیدن تغییرات وضعیت اتصال
    networkInfo.onConnectionChange.listen((isConnected) {
      if (mounted) {
        setState(() {
          _isOnline = isConnected;
        });

        // اگر به تازگی آنلاین شده‌ایم، پیام نمایش می‌دهیم
        if (isConnected) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('اتصال اینترنت برقرار شد.'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          // همگام‌سازی خودکار
          _manualSync();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'اتصال اینترنت قطع شد. داده‌ها در حالت آفلاین نمایش داده می‌شوند.',
              ),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    });
  }

  // همگام‌سازی دستی داده‌ها
  Future<void> _manualSync() async {
    if (!_isOnline || _isSyncing) return;

    setState(() {
      _isSyncing = true;
    });

    try {
      // استفاده از روش همگام‌سازی در OrderRepositoryOffline
      final repo = locator<OrderRepository>();
      if (repo is OrderRepositoryOffline) {
        await repo.syncWithServer();
      }

      // بروزرسانی لیست
      setState(() {
        _pageNumber = 1;
        _allOrders = [];
      });
      _cubit.getOrdersNew(
        _pageNumber,
        _orderId,
        _selectedDate,
        _selectedCustomer,
        latitude: _currentPosition?["latitude"].toString(),
        longitude: _currentPosition?["longitude"].toString(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('همگام‌سازی با موفقیت انجام شد'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطا در همگام‌سازی: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSyncing = false;
        });
      }
    }
  }

  // Helper method to change page and fetch data
  void _changePage(int newPage) {
    if (newPage == _pageNumber) {
      return;
    }

    setState(() {
      _pageNumber = newPage;
      _allOrders = [];
    });

    _cubit.getOrdersNew(
      _pageNumber,
      _orderId,
      _selectedDate,
      _selectedCustomer,
      latitude: _currentPosition?["latitude"].toString(),
      longitude: _currentPosition?["longitude"].toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "سفارش‌ها",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          // نشانگر دریافت اطلاعات مکانی
          if (_isGettingLocation)
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Row(
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'در حال دریافت موقعیت',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 10,
                      fontFamily: 'iranYekan',
                    ),
                  ),
                ],
              ),
            ),
          // نشانگر وضعیت آنلاین/آفلاین
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Row(
              children: [
                Icon(
                  _isOnline ? Icons.wifi : Icons.wifi_off,
                  color: _isOnline ? Colors.green : Colors.orange,
                  size: 18,
                ),
                const SizedBox(width: 4),
                Text(
                  _isOnline ? 'آنلاین' : 'آفلاین',
                  style: TextStyle(
                    color: _isOnline ? Colors.green : Colors.orange,
                    fontSize: 12,
                    fontFamily: 'iranYekan',
                  ),
                ),
              ],
            ),
          ),
          // دکمه همگام‌سازی
          IconButton(
            icon:
                _isSyncing
                    ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                    : const Icon(Icons.sync),
            tooltip: 'همگام‌سازی داده‌ها',
            onPressed: _isSyncing ? null : _manualSync,
          ),

          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.filter_list),
                if (_orderId != null ||
                    _selectedDate != null ||
                    _selectedCustomer != null)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _showFilterBottomSheet,
          ),
        ],
      ),
      body: BlocBuilder<OrderCubit, OrderState>(
        bloc: _cubit,
        builder: (context, state) {
          // نمایش loading indicator برای تمام صفحات
          if (state.orderDataStatus is OrderDataLoading) {
            if (_pageNumber == 1 && _allOrders.isEmpty) {
              // برای صفحه اول، loading indicator تمام صفحه
              return const Center(child: CircularProgressIndicator());
            } else if (_pageNumber > 1) {
              // برای صفحات بعدی، loading indicator در بالای لیست
              return Column(
                children: [
                  // Loading indicator در بالای صفحه
                  Container(
                    width: double.infinity,
                    color: AppColors.primaryColorLight,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.primaryColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'در حال دریافت سفارش‌های صفحه $_pageNumber...',
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'iranYekan',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // نمایش سفارشات قبلی
                  if (_allOrders.isNotEmpty)
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(8),
                        itemCount: _allOrders.length,
                        itemBuilder: (context, index) {
                          return _buildOrderCard(_allOrders[index], index);
                        },
                      ),
                    ),
                ],
              );
            }
          }

          if (state.orderDataStatus is OrderDataError) {
            return Center(
              child: Text(
                (state.orderDataStatus as OrderDataError).error,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state.orderDataStatus is OrderDataCompleted ||
              _allOrders.isNotEmpty) {
            // اگر پاسخ جدیدی دریافت کرده‌ایم، داده‌ها را به‌روزرسانی می‌کنیم
            if (state.orderDataStatus is OrderDataCompleted) {
              final response =
                  (state.orderDataStatus as OrderDataCompleted).response;

              // اگر currentPage و lastPage صفر هستند، از محاسبه استفاده می‌کنیم
              int currentPage = response.currentPage;
              int lastPage = response.lastPage;

              if (currentPage == 0) {
                currentPage = _pageNumber;
              }

              if (lastPage == 0 && response.total > 0 && response.perPage > 0) {
                lastPage = (response.total / response.perPage).ceil();
              }

              _hasMoreData = currentPage < lastPage;

              if (_pageNumber == 1) {
                _allOrders = response.data;
              } else {
                _allOrders.addAll(response.data);
              }
            }

            List<Widget> children = [
              // نشانگر بارگیری در بالای صفحه برای صفحات بعدی
              if (state.orderDataStatus is OrderDataLoading && _pageNumber > 1)
                Container(
                  width: double.infinity,
                  color: AppColors.primaryColorLight,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'در حال دریافت سفارش‌های بیشتر...',
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'iranYekan',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Content
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(8),
                  itemCount: _allOrders.length,
                  itemBuilder: (context, index) {
                    return _buildOrderCard(_allOrders[index], index);
                  },
                ),
              ),

              // Pagination پایین
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[800], // تیره‌تر کردن background
                  border: Border(top: BorderSide(color: Colors.grey[600]!)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // دکمه صفحه قبل
                    IconButton(
                      onPressed:
                          _pageNumber > 1
                              ? () => _changePage(_pageNumber - 1)
                              : null,
                      icon: Icon(
                        Icons.chevron_left,
                        color:
                            _pageNumber > 1
                                ? AppColors.primaryColor
                                : Colors.grey,
                      ),
                    ),

                    // اطلاعات صفحه
                    Column(
                      children: [
                        Text(
                          'صفحه $_pageNumber',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color:
                                Colors.white, // رنگ سفید برای background تیره
                            fontFamily: 'iranYekan',
                          ),
                        ),
                        Text(
                          '${_allOrders.length} سفارش',
                          style: TextStyle(
                            fontSize: 12,
                            color:
                                Colors
                                    .grey[300], // رنگ روشن‌تر برای background تیره
                            fontFamily: 'iranYekan',
                          ),
                        ),
                      ],
                    ),

                    // دکمه صفحه بعد
                    IconButton(
                      onPressed:
                          _hasMoreData
                              ? () => _changePage(_pageNumber + 1)
                              : null,
                      icon: Icon(
                        Icons.chevron_right,
                        color:
                            _hasMoreData ? AppColors.primaryColor : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ];

            return Column(children: children);
          }

          return const SizedBox();
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
