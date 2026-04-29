import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/common/widgets/loading_button.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/location_helper.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_order/data/model/order_request.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_state.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_state.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/new_offline_order_datasource.dart';
import 'package:iranwash/locator.dart';
import 'package:iranwash/features/feature_order/data/model/invoice_data.dart';

import '../../../../common/widgets/custom_appbar2.dart';

class AddOrderOfflinePage extends StatefulWidget {
  static const routeName = "/add-order-offline";

  final String? requestId;
  final Map<String, dynamic>? customerInfo;
  final Map<String, dynamic>? areaInfo;

  const AddOrderOfflinePage({
    super.key,
    this.requestId,
    this.customerInfo,
    this.areaInfo,
  });

  @override
  State<AddOrderOfflinePage> createState() => _AddOrderOfflinePageState();
}

class _AddOrderOfflinePageState extends State<AddOrderOfflinePage> {
  final _formKey = GlobalKey<FormState>();

  PrefsOperator prefsOperator = locator();

  // Controllers
  final _customerNameController = TextEditingController();
  final _customerFamilyController = TextEditingController();
  final _customerMobileController = TextEditingController();
  final _customer2MobileController = TextEditingController();
  final _addressController = TextEditingController();
  final _shippingCostController = TextEditingController();
  final _discountController = TextEditingController();

  // Date fields
  String? _receiveDate;
  String? _deliveryDate;

  // Area selection
  String? _selectedArea;
  int? _selectedAreaId;
  String? _selectedAreaName;

  // Payment status
  bool _isPaid = true;

  // Selected services
  List<Map<String, dynamic>> _selectedServices = [];
  final Map<int, TextEditingController> _serviceDescriptionControllers = {};
  final Map<int, TextEditingController> _serviceMeterControllers = {};

  // Order request model
  final OrderRequest _orderRequest = OrderRequest();
  final _offlineOrderDataSource = NewOfflineOrderDataSource(
    locator<AppDatabase>(),
  );

  // متغیر برای ذخیره موقعیت مکانی
  Map<String, dynamic>? _currentPosition;

  // تبدیل شماره ماه به نام فارسی
  String _getPersianMonth(int month) {
    const List<String> persianMonths = [
      'فروردین',
      'اردیبهشت',
      'خرداد',
      'تیر',
      'مرداد',
      'شهریور',
      'مهر',
      'آبان',
      'آذر',
      'دی',
      'بهمن',
      'اسفند',
    ];
    return persianMonths[month - 1];
  }

  // ساخت آیتم روز هفته
  Widget _weekDayItem(String label) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
          fontFamily: 'iranYekan',
        ),
      ),
    );
  }

  // ساخت گرید روزهای ماه
  Widget _buildDaysGrid(Jalali date, Function(int) onDaySelected) {
    final daysInMonth = date.monthLength;
    final firstDayOfMonth = Jalali(date.year, date.month, 1).weekDay;

    // تعداد روزهای خالی در ابتدای ماه
    int emptyCells = (firstDayOfMonth + 1) % 7;

    List<Widget> dayWidgets = [];

    // سلول‌های خالی ابتدای ماه
    for (int i = 0; i < emptyCells; i++) {
      dayWidgets.add(Container(width: 36, height: 36));
    }

    // روزهای ماه
    for (int i = 1; i <= daysInMonth; i++) {
      final isCurrentDay = i == date.day;
      dayWidgets.add(
        GestureDetector(
          onTap: () => onDaySelected(i),
          child: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isCurrentDay ? AppColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              i.toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isCurrentDay ? Colors.white : Colors.black,
                fontFamily: 'iranYekan',
              ),
            ),
          ),
        ),
      );
    }

    // تقسیم‌بندی روزها به سطرهای هفت‌تایی
    List<Widget> rows = [];
    for (int i = 0; i < dayWidgets.length; i += 7) {
      final rowItems = dayWidgets.sublist(
        i,
        i + 7 > dayWidgets.length ? dayWidgets.length : i + 7,
      );
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: rowItems,
          ),
        ),
      );
    }

    return Column(children: rows);
  }

  @override
  void dispose() {
    // Dispose controllers
    _customerNameController.dispose();
    _customerFamilyController.dispose();
    _customerMobileController.dispose();
    _customer2MobileController.dispose();
    _addressController.dispose();
    _shippingCostController.dispose();
    _discountController.dispose();
    _serviceDescriptionControllers.forEach(
      (_, controller) => controller.dispose(),
    );
    _serviceMeterControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    // دریافت موقعیت مکانی در زمان بارگذاری صفحه
    _getCurrentLocation();

    // Initialize with customer data from arguments if available
    if (widget.customerInfo != null) {
      _customerNameController.text = widget.customerInfo!['name'] ?? '';
      _customerFamilyController.text = widget.customerInfo!['family'] ?? '';
      _customerMobileController.text = widget.customerInfo!['mobile'] ?? '';
      _addressController.text = widget.customerInfo!['address'] ?? '';
    }

    // Initialize with area data if available
    if (widget.areaInfo != null) {
      _selectedAreaId = widget.areaInfo!['id'];
      _selectedAreaName = widget.areaInfo!['name'];
      _selectedArea = widget.areaInfo!['name'];
    }

    // Set default date to today
    final now = Jalali.now();
    _receiveDate =
        "${now.year}/${now.month.toString().padLeft(2, '0')}/${now.day.toString().padLeft(2, '0')}";

    // Fetch areas and services using local database first approach
    context.read<AreaCubit>().getAreasFromLocalOnly();
    context.read<ServiceCubit>().getServicesFromLocalOnly();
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
        print(
          'موقعیت مکانی آفلاین دریافت شد: ${positionData['latitude']}, ${positionData['longitude']}',
        );
      }
    } catch (e) {
      print('خطا در دریافت موقعیت مکانی آفلاین: $e');
    }
  }

  void _showServicesBottomSheet(BuildContext parentContext) {
    // Get the cubit from the parent context before opening the modal
    final serviceCubit = parentContext.read<ServiceCubit>();

    showModalBottomSheet(
      context: parentContext,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (modalContext) => StatefulBuilder(
            builder: (modalContext, modalSetState) {
              return Container(
                height: MediaQuery.of(modalContext).size.height * 0.9,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    // Header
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
                            'انتخاب خدمات',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(modalContext),
                          ),
                        ],
                      ),
                    ),
                    // Services List
                    Expanded(
                      child: BlocProvider.value(
                        value: serviceCubit,
                        child: Builder(
                          builder: (blocContext) {
                            return BlocBuilder<ServiceCubit, ServiceState>(
                              builder: (_, state) {
                                if (state.serviceDataStatus
                                    is ServiceDataLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                } else if (state.serviceDataStatus
                                    is ServiceDataCompleted) {
                                  final serviceModel =
                                      (state.serviceDataStatus
                                              as ServiceDataCompleted)
                                          .services;
                                  final services = serviceModel.data;

                                  return ListView.builder(
                                    padding: const EdgeInsets.all(16),
                                    itemCount: services.length,
                                    itemBuilder: (context, index) {
                                      final service = services[index];

                                      // Find if service already exists in our local list and get its count
                                      int count = 0;
                                      for (var selectedService
                                          in _selectedServices) {
                                        if (selectedService['id'] ==
                                            service.id) {
                                          count = selectedService['count'];
                                          break;
                                        }
                                      }

                                      return Card(
                                        margin: const EdgeInsets.only(
                                          bottom: 8,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          service.name,
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                        ),
                                                        const SizedBox(
                                                          height: 4,
                                                        ),
                                                        Text(
                                                          service.inputMode ==
                                                                  'count_meter'
                                                              ? '${UtilFunctions.formatPrice(service.price)} ریال / متر'
                                                              : '${UtilFunctions.formatPrice(service.price)} ریال',
                                                          style: TextStyle(
                                                            color:
                                                                Colors
                                                                    .grey[600],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 2,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        IconButton(
                                                          icon: const Icon(
                                                            Icons
                                                                .remove_circle_outline,
                                                          ),
                                                          onPressed: () {
                                                            if (count > 0) {
                                                              modalSetState(() {
                                                                _updateServiceCount(
                                                                  service.id,
                                                                  service.name,
                                                                  service.price,
                                                                  service
                                                                      .inputMode,
                                                                  count - 1,
                                                                );
                                                                setState(() {});
                                                              });
                                                            }
                                                          },
                                                        ),
                                                        Text(
                                                          count.toString(),
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                        ),
                                                        IconButton(
                                                          icon: const Icon(
                                                            Icons
                                                                .add_circle_outline,
                                                          ),
                                                          onPressed: () {
                                                            modalSetState(() {
                                                              _updateServiceCount(
                                                                service.id,
                                                                service.name,
                                                                service.price,
                                                                service
                                                                    .inputMode,
                                                                count + 1,
                                                              );
                                                              setState(() {});
                                                            });
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              // اضافه کردن فیلد متر برای سرویس‌های count_meter در خط جداگانه
                                              if (count > 0 &&
                                                  service.inputMode ==
                                                      'count_meter')
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 8.0,
                                                      ),
                                                  child: Row(
                                                    children: [
                                                      const Text(
                                                        'متر:',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      SizedBox(
                                                        width: 80,
                                                        child: TextField(
                                                          controller:
                                                              _serviceMeterControllers
                                                                  .putIfAbsent(
                                                                    service.id,
                                                                    () => TextEditingController(
                                                                      text: '1',
                                                                    ),
                                                                  ),
                                                          decoration: const InputDecoration(
                                                            labelText: 'متر',
                                                            contentPadding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 4,
                                                                ),
                                                            border:
                                                                OutlineInputBorder(),
                                                            isDense: true,
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly,
                                                          ],
                                                          textAlign:
                                                              TextAlign.center,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                          onChanged: (value) {
                                                            modalSetState(() {
                                                              _updateServiceMeter(
                                                                service.id,
                                                                service.price,
                                                              );
                                                              setState(() {});
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              // User input description section
                                              if (count > 0)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 8.0,
                                                      ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Divider(),
                                                      const SizedBox(height: 4),
                                                      Text(
                                                        'توضیحات سفارش:',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color:
                                                              Colors.grey[700],
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      TextField(
                                                        controller:
                                                            _serviceDescriptionControllers
                                                                .putIfAbsent(
                                                                  service.id,
                                                                  () =>
                                                                      TextEditingController(),
                                                                ),
                                                        decoration: const InputDecoration(
                                                          hintText:
                                                              'توضیحات مشتری را وارد کنید...',
                                                          contentPadding:
                                                              EdgeInsets.symmetric(
                                                                horizontal: 12,
                                                                vertical: 8,
                                                              ),
                                                          border:
                                                              OutlineInputBorder(),
                                                          isDense: true,
                                                        ),
                                                        style: const TextStyle(
                                                          fontSize: 13,
                                                        ),
                                                        maxLines: 2,
                                                        onChanged: (value) {
                                                          // Find the service and update its description
                                                          for (
                                                            int i = 0;
                                                            i <
                                                                _selectedServices
                                                                    .length;
                                                            i++
                                                          ) {
                                                            if (_selectedServices[i]['id'] ==
                                                                service.id) {
                                                              modalSetState(() {
                                                                _selectedServices[i]['description'] =
                                                                    value;
                                                                setState(() {});
                                                              });
                                                              break;
                                                            }
                                                          }
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                } else if (state.serviceDataStatus
                                    is ServiceDataError) {
                                  return Center(
                                    child: Text(
                                      (state.serviceDataStatus
                                              as ServiceDataError)
                                          .error,
                                      style: const TextStyle(color: Colors.red),
                                    ),
                                  );
                                } else {
                                  return const Center(
                                    child: Text('لطفا منتظر بمانید...'),
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
    );
  }

  void _updateServiceCount(
    int id,
    String name,
    int price,
    String inputMode,
    int count,
  ) {
    // Check if service already exists in our list
    bool found = false;
    for (int i = 0; i < _selectedServices.length; i++) {
      if (_selectedServices[i]['id'] == id) {
        if (count > 0) {
          // Update count
          _selectedServices[i]['count'] = count;
          _selectedServices[i]['input_mode'] = inputMode;

          // Calculate total based on input mode
          if (inputMode == 'count_meter') {
            int meter =
                int.tryParse(_serviceMeterControllers[id]?.text ?? '1') ?? 1;
            _selectedServices[i]['meter'] = meter;
            _selectedServices[i]['total'] = price * meter; // قیمت × متر
          } else {
            _selectedServices[i]['total'] = price * count; // قیمت × تعداد
          }

          // Keep the description if it exists
          if (!_serviceDescriptionControllers.containsKey(id)) {
            _serviceDescriptionControllers[id] = TextEditingController();
          }
        } else {
          // Remove if count is 0
          _selectedServices.removeAt(i);
          // Remove the controllers if they exist
          if (_serviceDescriptionControllers.containsKey(id)) {
            _serviceDescriptionControllers[id]!.dispose();
            _serviceDescriptionControllers.remove(id);
          }
          if (_serviceMeterControllers.containsKey(id)) {
            _serviceMeterControllers[id]!.dispose();
            _serviceMeterControllers.remove(id);
          }
        }
        found = true;
        break;
      }
    }

    // If not found and count > 0, add new service
    if (!found && count > 0) {
      Map<String, dynamic> serviceData = {
        'id': id,
        'title': name,
        'price': price,
        'count': count,
        'input_mode': inputMode,
        'description': '',
      };

      // Calculate total based on input mode
      if (inputMode == 'count_meter') {
        int meter = 1; // Default meter value
        serviceData['meter'] = meter;
        serviceData['total'] = price * meter; // قیمت × متر
        // Create meter controller with default value
        if (!_serviceMeterControllers.containsKey(id)) {
          _serviceMeterControllers[id] = TextEditingController(text: '1');
        }
      } else {
        serviceData['total'] = price * count; // قیمت × تعداد
      }

      _selectedServices.add(serviceData);

      // Create a controller for this service
      if (!_serviceDescriptionControllers.containsKey(id)) {
        _serviceDescriptionControllers[id] = TextEditingController();
      }
    }
  }

  void _updateServiceMeter(int serviceId, int unitPrice) {
    int meter =
        int.tryParse(_serviceMeterControllers[serviceId]?.text ?? '1') ?? 1;

    // Find and update the service meter value and recalculate price
    for (int i = 0; i < _selectedServices.length; i++) {
      if (_selectedServices[i]['id'] == serviceId) {
        _selectedServices[i]['meter'] = meter;
        // برای count_meter قیمت = قیمت واحد × متر
        _selectedServices[i]['total'] = unitPrice * meter;
        break;
      }
    }
  }

  // Calculate total price for all services
  int _calculateTotalPrice() {
    int total = 0;
    for (var service in _selectedServices) {
      total += service['total'] as int;
    }
    return total;
  }

  int _calculateDiscount() {
    if (_discountController.text.isEmpty) return 0;
    return int.tryParse(_discountController.text) ?? 0;
  }

  int _calculateShippingCost() {
    if (_shippingCostController.text.isEmpty) return 0;
    return int.tryParse(_shippingCostController.text) ?? 0;
  }

  // Calculate final price
  int _calculateFinalPrice() {
    int servicesTotal = _calculateTotalPrice();
    // حذف شده: هزینه حمل و نقل و تخفیف
    return servicesTotal;
  }

  // Method to save order offline
  void _saveOrderOffline() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedServices.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لطفا حداقل یک خدمت انتخاب کنید')),
        );
        return;
      }

      if (_receiveDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لطفا تاریخ دریافت را انتخاب کنید')),
        );
        return;
      }

      if (_selectedAreaId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لطفا منطقه را انتخاب کنید')),
        );
        return;
      }

      // Debug: بررسی مقدار requestId
      print('DEBUG: widget.requestId = ${widget.requestId}');
      print('DEBUG: widget.requestId is null: ${widget.requestId == null}');

      // Prepare order data
      _orderRequest.reset();
      _orderRequest.getDate = _receiveDate;
      _orderRequest.requestId = widget.requestId;
      _orderRequest.address = _addressController.text;
      _orderRequest.mobile1 = _customerMobileController.text;
      _orderRequest.mobile2 =
          _customer2MobileController.text.isEmpty
              ? null
              : _customer2MobileController.text;
      _orderRequest.areaId = _selectedAreaId;
      _orderRequest.payStatus = _isPaid;

      // اضافه کردن موقعیت مکانی به درخواست سفارش
      if (_currentPosition != null) {
        _orderRequest.latitude = _currentPosition!['latitude'].toString();
        _orderRequest.longitude = _currentPosition!['longitude'].toString();
      }

      // Add carpets (services)
      for (var service in _selectedServices) {
        int? meter;

        // اگر سرویس دارای input_mode برابر count_meter است
        if (service['input_mode'] == 'count_meter') {
          // اگر meter در service موجود است از آن استفاده کن
          if (service['meter'] != null) {
            meter = (service['meter'] as num).toInt();
          } else {
            // وگرنه از کنترلر متراژ استفاده کن
            final meterController = _serviceMeterControllers[service['id']];
            if (meterController != null) {
              meter = int.tryParse(meterController.text) ?? 1;
            } else {
              meter = 1; // مقدار پیش‌فرض
            }
          }
        }

        _orderRequest.addCarpet(
          service['id'],
          service['count'],
          service['description'] ?? '',
          meter: meter,
        );
      }

      // Get shipping cost and discount (set to 0 since fields are hidden)
      int shippingCost = 0;
      int discount = 0;

      // Save to database using the new data source
      _offlineOrderDataSource
          .saveOfflineOrder(
            orderRequest: _orderRequest,
            customerName: _customerNameController.text,
            customerFamily: _customerFamilyController.text,
            customerMobile: _customerMobileController.text,
            customerMobile2:
                _customer2MobileController.text.isEmpty
                    ? null
                    : _customer2MobileController.text,
            areaId: _selectedAreaId,
            areaName: _selectedAreaName,
            shippingCost: shippingCost,
            discount: discount,
            selectedServices: _selectedServices,
          )
          .then((orderId) {
            // Show success dialog with print option
            _showSuccessDialog(orderId);

            // Reset form
            _formKey.currentState?.reset();
            setState(() {
              _selectedServices = [];
              _serviceDescriptionControllers.forEach(
                (_, controller) => controller.dispose(),
              );
              _serviceDescriptionControllers.clear();
              _serviceMeterControllers.forEach(
                (_, controller) => controller.dispose(),
              );
              _serviceMeterControllers.clear();
              _receiveDate = null;
              _deliveryDate = null;
              _selectedArea = null;
              _selectedAreaId = null;
              _addressController.clear();
              _customerNameController.clear();
              _customerFamilyController.clear();
              _customerMobileController.clear();
              _customer2MobileController.clear();
              _shippingCostController.clear();
              _discountController.clear();
            });
          })
          .catchError((error) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('خطا در ثبت سفارش: $error')));
          });
    }
  }

  // Show success dialog with print option
  void _showSuccessDialog(int orderId) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(
              'سفارش با موفقیت ثبت شد',
              style: TextStyle(
                fontFamily: 'iranYekan',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            content: Text('سفارش با شناسه $orderId با موفقیت ذخیره شد.'),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  _printOrder(orderId); // Print order
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text('پرینت', style: TextStyle(fontSize: 16)),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                },
                child: const Text('بستن', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
    );
  }

  // Print order method
  void _printOrder(int orderId) async {
    try {
      // Retrieve the order details
      final orders = await _offlineOrderDataSource.getAllOfflineOrders();
      final order = orders.firstWhere((order) => order.id == orderId);

      // Convert to InvoiceData format
      final invoiceData = InvoiceData(
        orderId: order.serverOrderId ?? 0,
        customerName: "${order.customerName} ${order.customerFamily}",
        driverName:
            (prefsOperator.getUsername() +
                " " +
                prefsOperator
                    .getUserFamily()), // No driver for offline orders yet
        customerAddress: order.areaName + " - " + order.address,
        customerPhone: order.customerMobile,
        receiveDate: order.receiveDate,
        deliveryDate: "---", // No delivery date for offline orders yet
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

      // Navigate to invoice page with the flag indicating it's a pre-invoice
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
    // Button for order submission
    Widget submitButton() {
      return SizedBox(
        height: 55,
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.white,
          ),
          onPressed: _saveOrderOffline,
          child: const Text('ثبت سفارش', style: TextStyle(fontSize: 18)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: const CustomAppbar2("ثبت سفارش آفلاین"),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Card for customer information
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'اطلاعات مشتری',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Customer name field
                    TextFormField(
                      controller: _customerNameController,
                      decoration: const InputDecoration(
                        labelText: 'نام مشتری',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'لطفا نام مشتری را وارد کنید';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Customer family field
                    TextFormField(
                      controller: _customerFamilyController,
                      decoration: const InputDecoration(
                        labelText: 'نام خانوادگی مشتری',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'لطفا نام خانوادگی مشتری را وارد کنید';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Customer mobile
                    TextFormField(
                      controller: _customerMobileController,
                      decoration: const InputDecoration(
                        labelText: 'موبایل مشتری',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'لطفا شماره موبایل مشتری را وارد کنید';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Second mobile (optional)
                    TextFormField(
                      controller: _customer2MobileController,
                      decoration: const InputDecoration(
                        labelText: 'موبایل دوم (اختیاری)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                  ],
                ),
              ),
            ),

            // Card for order details
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'جزئیات سفارش',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Receive date
                    InkWell(
                      onTap: () async {
                        Jalali? picked = await showPersianDatePicker(
                          context: context,
                          initialDate: Jalali.now(),
                          firstDate: Jalali.now(),
                          lastDate: Jalali(1405, 12),
                        );
                        if (picked != null) {
                          setState(() {
                            _receiveDate =
                                "${picked.year}/${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}";
                          });
                        }
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'تاریخ دریافت',
                          border: OutlineInputBorder(),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _receiveDate ?? 'انتخاب تاریخ',
                              style: TextStyle(
                                fontFamily: 'iranYekan',
                                color:
                                    _receiveDate == null
                                        ? Colors.grey
                                        : Colors.black,
                              ),
                            ),
                            Icon(
                              Icons.calendar_today,
                              color: AppColors.primaryColor,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Area selection
                    BlocBuilder<AreaCubit, AreaState>(
                      builder: (context, state) {
                        if (state.areaDataStatus is AreaDataLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state.areaDataStatus is AreaDataCompleted) {
                          final areaModel =
                              (state.areaDataStatus as AreaDataCompleted).areas;
                          final areas = areaModel.data;

                          Map<String, int> areaMap = {};
                          List<String> areaNames = [];

                          for (var area in areas) {
                            for (var child in area.children) {
                              String areaFullName =
                                  "${child.name} (${area.name})";
                              areaNames.add(areaFullName);
                              areaMap[areaFullName] = child.id;
                            }
                          }

                          // Find the current selection if any
                          String? selected;
                          if (_selectedAreaId != null &&
                              _selectedAreaName != null) {
                            for (var entry in areaMap.entries) {
                              if (entry.value == _selectedAreaId) {
                                selected = entry.key;
                                break;
                              }
                            }
                          }

                          return Container(
                            height: 70,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownFlutter.search(
                              hintText: 'انتخاب منطقه',
                              items: areaNames,
                              initialItem: selected,
                              excludeSelected: false,
                              onChanged: (value) {
                                if (value != null &&
                                    areaMap.containsKey(value)) {
                                  setState(() {
                                    _selectedAreaId = areaMap[value];
                                    // Extract just the area name without parent info
                                    _selectedAreaName = value.split(" (").first;
                                    _selectedArea = value;
                                  });
                                }
                              },
                            ),
                          );
                        } else {
                          return const Text('خطا در بارگذاری مناطق');
                        }
                      },
                    ),
                    const SizedBox(height: 16),

                    // Address field
                    TextFormField(
                      controller: _addressController,
                      decoration: const InputDecoration(
                        labelText: 'آدرس',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'لطفا آدرس را وارد کنید';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Payment status
                    Row(
                      children: [
                        const Text('وضعیت پرداخت:'),
                        const SizedBox(width: 16),
                        Switch(
                          value: _isPaid,
                          onChanged: (value) {
                            setState(() {
                              _isPaid = value;
                            });
                          },
                        ),
                        Text(_isPaid ? 'پرداخت شده' : 'پرداخت نشده'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Card for services
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'خدمات',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            print(
                              "Service button pressed - ServiceCubit available: ${context.read<ServiceCubit>() != null ? 'Yes' : 'No'}",
                            );
                            _showServicesBottomSheet(
                              context,
                            ); // Use builderContext instead
                          },
                          icon: const Icon(Icons.add),
                          label: const Text(
                            'افزودن خدمات',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    if (_selectedServices.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 8),

                      // Selected services list
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _selectedServices.length,
                        itemBuilder: (context, index) {
                          final service = _selectedServices[index];
                          // نمایش اطلاعات سرویس بر اساس input_mode
                          String subtitle;
                          if (service['input_mode'] == 'count_meter') {
                            subtitle =
                                '${service['count']} عدد × ${service['meter'] ?? 1} متر × ${UtilFunctions.formatPrice(service['price'])} ریال';
                          } else {
                            subtitle =
                                '${service['count']} عدد × ${UtilFunctions.formatPrice(service['price'])} ریال';
                          }

                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(service['title']),
                            subtitle: Text(subtitle),
                            trailing: Text(
                              '${UtilFunctions.formatPrice(service['total'])} ریال',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 16),
                      const Divider(),

                      // Total price
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'مجموع:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${UtilFunctions.formatPrice(_calculateFinalPrice())} ریال',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Submit button
            submitButton(),
          ],
        ),
      ),
    );
  }
}
