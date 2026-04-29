import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/common/widgets/custom_error_alert_dialog.dart';
import 'package:iranwash/common/widgets/primary_button.dart';
import 'package:iranwash/common/widgets/secondary_button.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/services/connectivity_service.dart';
import 'package:iranwash/core/utils/location_helper.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_order/presentation/screens/add_order_page.dart';
import 'package:iranwash/features/feature_order/presentation/screens/add_order_offline_page.dart';
import 'package:iranwash/features/feature_request/data/models/requests_model.dart';
import 'package:iranwash/features/feature_request/presentaion/blocs/request/request_cubit.dart';
import 'package:iranwash/locator.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';

class RequestListPage extends StatefulWidget {
  static const routeName = "/requests";
  const RequestListPage({super.key});

  @override
  State<RequestListPage> createState() => _RequestListPageState();
}

class _RequestListPageState extends State<RequestListPage> {
  int _pageNumber = 1;
  late final RequestCubit _cubit;
  List<Datum> _allRequests = [];
  bool _hasMoreData = true;
  bool _isOnline = true;
  bool _isSyncing = false;
  bool _isGettingLocation = false;

  // Location variables
  Map<String, dynamic>? _currentPosition;

  // Filter variables
  String? _requestId;
  String? _selectedDate;
  String? _customerName;
  String? _selectedStatus;
  final _formKey = GlobalKey<FormState>();

  // Status options
  final List<String> _statusOptions = [
    'تکمیل شده',
    'همه',
    'ارسال به راننده',
    'در انتظار تایید',
    'لغو شده',
  ];

  @override
  void initState() {
    super.initState();
    _cubit = RequestCubit(locator());
    _initializeData();
    _checkConnection();
  }

  // Initialize data with location
  Future<void> _initializeData() async {
    setState(() {
      _isGettingLocation = true;
      _pageNumber = 1;
      _allRequests = [];
    });

    try {
      await _getCurrentLocation();

      if (_currentPosition != null) {
        _cubit.getRequests(
          _pageNumber,
          _requestId,
          _selectedDate,
          _customerName,
          _selectedStatus,
          latitude: _currentPosition?["latitude"].toString(),
          longitude: _currentPosition?["longitude"].toString(),
        );
      } else {
        _cubit.getRequests(
          _pageNumber,
          _requestId,
          _selectedDate,
          _customerName,
          _selectedStatus,
          latitude: null,
          longitude: null,
        );
      }
    } catch (e) {
      _cubit.getRequests(
        _pageNumber,
        _requestId,
        _selectedDate,
        _customerName,
        _selectedStatus,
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

  // بررسی وضعیت اتصال
  void _checkConnection() async {
    final networkInfo = locator<NetworkInfo>();

    _isOnline = await networkInfo.isConnected;
    if (mounted) setState(() {});

    networkInfo.onConnectionChange.listen((isConnected) {
      if (mounted) {
        setState(() {
          _isOnline = isConnected;
        });

        if (isConnected) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('اتصال اینترنت برقرار شد.'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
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
    if (!_isOnline) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('برای همگام‌سازی داده‌ها به اینترنت متصل شوید.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSyncing = true;
    });

    try {
      await locator<ConnectivityService>().manualSync();

      _pageNumber = 1;
      _allRequests = [];
      _cubit.getRequests(
        1,
        _requestId,
        _selectedDate,
        _customerName,
        _selectedStatus,
        latitude: _currentPosition?["latitude"].toString(),
        longitude: _currentPosition?["longitude"].toString(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('داده‌ها با موفقیت همگام‌سازی شدند.'),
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
      _allRequests = [];
      _hasMoreData = true; // Reset _hasMoreData برای صفحه جدید
    });

    _cubit.getRequests(
      _pageNumber,
      _requestId,
      _selectedDate,
      _customerName,
      _selectedStatus,
      latitude: _currentPosition?["latitude"].toString(),
      longitude: _currentPosition?["longitude"].toString(),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'فیلتر درخواست‌ها',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  // Customer ID
                  TextFormField(
                    initialValue: _requestId,
                    decoration: const InputDecoration(
                      labelText: 'شناسه درخواست',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _requestId = value.isEmpty ? null : value;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Date Picker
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
                            final formattedDate =
                                "${picked.year.toString()}/"
                                "${picked.month.toString().padLeft(2, '0')}/"
                                "${picked.day.toString().padLeft(2, '0')}";

                            setState(() {
                              _selectedDate = formattedDate;
                            });

                            setStateBottomSheet(() {});
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(_selectedDate ?? 'انتخاب تاریخ'),
                              const Icon(Icons.calendar_today),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  // Customer Name
                  TextFormField(
                    initialValue: _customerName,
                    decoration: const InputDecoration(
                      labelText: 'نام مشتری',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _customerName = value.isEmpty ? null : value;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Status Dropdown
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'وضعیت',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedStatus,
                    items:
                        _statusOptions.map((String status) {
                          return DropdownMenuItem<String>(
                            value: status == 'همه' ? null : status,
                            child: Text(status),
                          );
                        }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedStatus = newValue;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          buttonText: 'اعمال فیلتر',
                          onPress: () {
                            setState(() {
                              _pageNumber = 1;
                              _allRequests = [];
                            });
                            _cubit.getRequests(
                              1,
                              _requestId,
                              _selectedDate,
                              _customerName,
                              _selectedStatus,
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
                              _requestId = null;
                              _selectedDate = null;
                              _customerName = null;
                              _selectedStatus = null;
                              _pageNumber = 1;
                              _allRequests = [];
                            });
                            _cubit.getRequests(
                              1,
                              null,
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
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
    );
  }

  // Helper method to build individual request card
  Widget _buildRequestCard(Datum request) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    'درخواست شماره ی : ${request.id}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'iranYekan',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    _buildOfflineIndicator(),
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
                        request.status.toString(),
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
              ],
            ),
            const Divider(height: 16),
            _buildInfoRow(
              Icons.person,
              'نام مشتری:',
              (request.customer.name + " " + request.customer.family),
            ),
            _buildInfoRow(Icons.phone, 'شماره تماس:', request.mobile ?? ""),
            _buildInfoRow(
              Icons.location_on,
              'آدرس:',
              (request.area.name + " - " + request.address),
            ),
            _buildInfoRow(
              Icons.calendar_today,
              'تاریخ دریافت:',
              request.getDate.toString(),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    if (_isOnline) {
                      Navigator.pushNamed(
                        context,
                        AddOrderPage.routeName,
                        arguments: {
                          'requestId': request.id.toString(),
                          'customerInfo': {
                            'id': request.customer.id,
                            'name': request.customer.name,
                            'family': request.customer.family,
                            'fullName':
                                "${request.customer.name} ${request.customer.family}",
                            'mobile': request.mobile ?? "",
                            'address': request.address,
                          },
                          'areaInfo': {
                            'id': request.area.id,
                            'name': request.area.name,
                          },
                        },
                      );
                    } else {
                      Navigator.pushNamed(
                        context,
                        AddOrderOfflinePage.routeName,
                        arguments: {
                          'requestId': request.id.toString(),
                          'customerInfo': {
                            'id': request.customer.id,
                            'name': request.customer.name,
                            'family': request.customer.family,
                            'fullName':
                                "${request.customer.name} ${request.customer.family}",
                            'mobile': request.mobile ?? "",
                            'address': request.address,
                          },
                          'areaInfo': {
                            'id': request.area.id,
                            'name': request.area.name,
                          },
                        },
                      );
                    }
                  },
                  icon: Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: Text(
                    'ثبت سفارش',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'iranYekan',
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build info rows in the card
  Widget _buildInfoRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
              fontFamily: 'iranYekan',
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              value ?? 'نامشخص',
              style: const TextStyle(fontSize: 14, fontFamily: 'iranYekan'),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // متد کمکی برای ساخت نشانگر آفلاین
  Widget _buildOfflineIndicator() {
    if (!_isOnline) {
      return const Icon(Icons.wifi_off, color: Colors.orange, size: 16);
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "لیست درخواست‌ها",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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
            // دکمه بارگیری مجدد
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'بارگیری مجدد داده‌ها',
              onPressed: () {
                setState(() {
                  _pageNumber = 1;
                  _allRequests = [];
                });
                _cubit.getRequests(
                  1,
                  _requestId,
                  _selectedDate,
                  _customerName,
                  _selectedStatus,
                  latitude: _currentPosition?["latitude"].toString(),
                  longitude: _currentPosition?["longitude"].toString(),
                );
              },
            ),

            // نشانگر وضعیت آنلاین/آفلاین
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Row(
                children: [
                  Icon(
                    _isOnline ? Icons.wifi : Icons.wifi_off,
                    color: _isOnline ? Colors.green : Colors.orange,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _isOnline ? 'آنلاین' : 'آفلاین',
                    style: TextStyle(
                      color: _isOnline ? Colors.green : Colors.orange,
                      fontSize: 12,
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
            // دکمه فیلتر
            IconButton(
              icon: Stack(
                children: [
                  const Icon(Icons.filter_list),
                  if (_requestId != null ||
                      _selectedDate != null ||
                      _customerName != null ||
                      _selectedStatus != null)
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
              tooltip: 'فیلتر',
              onPressed: _showFilterBottomSheet,
            ),
          ],
        ),
        body: BlocConsumer<RequestCubit, RequestState>(
          listener: (context, state) {
            if (state.requestDataStatus is RequestDataError) {
              final RequestDataError errorState =
                  state.requestDataStatus as RequestDataError;
              List<String> errors = [errorState.error];
              UtilFunctions().showCustomErrorAlertDialog(context, errors);
            } else if (state.requestDataStatus is RequestDataCompleted) {
              final RequestDataCompleted completedState =
                  state.requestDataStatus as RequestDataCompleted;
              final RequestsModel response = completedState.response;

              // استفاده مستقیم از مقادیر سرور
              int currentPage = response.currentPage;
              int lastPage = response.lastPage;

              // اگر مقادیر سرور صفر هستند، از محاسبه استفاده می‌کنیم
              if (currentPage == 0) {
                currentPage = _pageNumber;
              }

              if (lastPage == 0 && response.total > 0 && response.perPage > 0) {
                lastPage = (response.total / response.perPage).ceil();
              }

              // محاسبه _hasMoreData
              _hasMoreData = currentPage < lastPage;

              setState(() {
                if (_pageNumber == 1) {
                  _allRequests = response.data;
                } else {
                  _allRequests.addAll(response.data);
                }
              });
            }
          },
          builder: (context, state) {
            // نمایش loading indicator برای تمام صفحات
            if (state.requestDataStatus is RequestDataLoading) {
              if (_pageNumber == 1 && _allRequests.isEmpty) {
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
                              'در حال دریافت درخواست‌های صفحه $_pageNumber...',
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
                    // نمایش درخواست‌های قبلی
                    if (_allRequests.isNotEmpty)
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: _allRequests.length,
                          itemBuilder: (context, index) {
                            return _buildRequestCard(_allRequests[index]);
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
                        border: Border(
                          top: BorderSide(color: Colors.grey[600]!),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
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
                          Column(
                            children: [
                              Text(
                                'صفحه $_pageNumber',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color:
                                      Colors
                                          .white, // رنگ سفید برای background تیره
                                  fontFamily: 'iranYekan',
                                ),
                              ),
                              Text(
                                '${_allRequests.length} درخواست (صفحه $_pageNumber)',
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
                          IconButton(
                            onPressed:
                                _hasMoreData
                                    ? () => _changePage(_pageNumber + 1)
                                    : null,
                            icon: Icon(
                              Icons.chevron_right,
                              color:
                                  _hasMoreData
                                      ? AppColors.primaryColor
                                      : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }
            }

            List<Widget> children = [
              // Content
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _allRequests.length,
                  itemBuilder: (context, index) {
                    return _buildRequestCard(_allRequests[index]);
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
                              ? () {
                                _changePage(_pageNumber - 1);
                              }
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
                          '${_allRequests.length} درخواست (صفحه $_pageNumber)',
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
                              ? () {
                                _changePage(_pageNumber + 1);
                              }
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
          },
        ),
      ),
    );
  }
}
