import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/common/widgets/loading_button.dart';
import 'package:iranwash/common/widgets/primary_button.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/location_helper.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_cubit.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_data_status.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_state.dart';
import 'package:iranwash/features/feature_order/data/model/order_request.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';
import 'package:iranwash/features/feature_order/data/model/invoice_data.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/new_offline_order_datasource.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_state.dart';
import 'package:iranwash/invoice_page.dart';
import 'package:iranwash/locator.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_state.dart';
import 'package:iranwash/features/feature_order/data/model/area_model.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_state.dart';
import 'package:dropdown_flutter/custom_dropdown.dart';

import '../../../../common/widgets/custom_appbar2.dart';

class AddOrderPage extends StatefulWidget {
  static const routeName = "/add-order";

  final String? requestId;
  final Map<String, dynamic>? customerInfo;
  final Map<String, dynamic>? areaInfo;

  const AddOrderPage({
    super.key,
    this.requestId,
    this.customerInfo,
    this.areaInfo,
  });

  @override
  State<AddOrderPage> createState() => _AddOrderPageState();
}

class _AddOrderPageState extends State<AddOrderPage> {
  final _formKey = GlobalKey<FormState>();

  String? _receiveDate;
  String? _deliveryDate;
  String? _selectedCustomerName;
  String? _selectedCustomerMobile;
  String? _selectedCustomerMobile2;
  String? _selectedCustomerAddress;
  String? _selectedArea;
  final _shippingCostController = TextEditingController();
  final _discountController = TextEditingController();
  final _mobileController = TextEditingController();
  final _mobile2Controller = TextEditingController();
  bool _isPaid = true;

  final _customerIdController = TextEditingController();
  final _customerNameController = TextEditingController();
  final _customerFamilyController = TextEditingController();
  final _customerMobileController = TextEditingController();

  // New controllers for customer name and family fields
  final _customerNameFieldController = TextEditingController();
  final _customerFamilyFieldController = TextEditingController();
  bool _showCustomerFields = false; // Control visibility of name/family fields

  int? customerId;
  int? _selectedAreaId;
  String? _selectedAreaName;

  List<Map<String, dynamic>> _selectedServices = [];

  final Map<int, TextEditingController> _serviceDescriptionControllers = {};
  final Map<int, TextEditingController> _serviceMeterControllers = {};

  final TextEditingController _addressController = TextEditingController();
  final OrderRequest _orderRequest = OrderRequest();

  // متغیر برای ذخیره موقعیت مکانی
  Map<String, dynamic>? _currentPosition;

  // متغیر برای ذخیره شناسه سفارش آفلاین
  int? _offlineOrderId;

  // منبع داده آفلاین
  late final NewOfflineOrderDataSource _offlineOrderDataSource;

  @override
  void initState() {
    super.initState();

    // مقداردهی اولیه منبع داده آفلاین
    _offlineOrderDataSource = NewOfflineOrderDataSource(locator());

    // دریافت موقعیت مکانی در زمان بارگذاری صفحه
    _getCurrentLocation();

    // Initialize with customer data from arguments if available
    if (widget.customerInfo != null) {
      customerId = widget.customerInfo!['id'];
      _selectedCustomerName = widget.customerInfo!['fullName'];
      _selectedCustomerMobile = widget.customerInfo!['mobile'];
      _selectedCustomerAddress = widget.customerInfo!['address'];

      // Set controller values
      _mobileController.text = widget.customerInfo!['mobile'] ?? '';
      _addressController.text = widget.customerInfo!['address'] ?? '';
    }

    // Initialize with area data if available
    if (widget.areaInfo != null) {
      _selectedAreaId = widget.areaInfo!['id'];
      _selectedAreaName = widget.areaInfo!['name'];
      _selectedArea = widget.areaInfo!['name'];
    }

    // Initialize the address controller when a customer is selected
    if (_selectedCustomerAddress != null) {
      _addressController.text = _selectedCustomerAddress!;
    }
  }

  @override
  void dispose() {
    // Dispose controllers
    _addressController.dispose();
    _customerNameFieldController.dispose();
    _customerFamilyFieldController.dispose();
    _serviceDescriptionControllers.forEach(
      (_, controller) => controller.dispose(),
    );
    _serviceMeterControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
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

  // ذخیره سفارش در دیتابیس محلی قبل از ارسال به سرور
  Future<void> _saveOrderLocally() async {
    try {
      // تعیین نام و نام خانوادگی مشتری
      String customerName = _selectedCustomerName ?? 'نامشخص';
      String customerFamily = '';

      if (_showCustomerFields) {
        customerName = _customerNameFieldController.text;
        customerFamily = _customerFamilyFieldController.text;
      } else if (_selectedCustomerName != null) {
        // تقسیم نام کامل به نام و نام خانوادگی
        final nameParts = _selectedCustomerName!.split(' ');
        if (nameParts.length > 1) {
          customerName = nameParts.first;
          customerFamily = nameParts.skip(1).join(' ');
        } else {
          customerFamily = '';
        }
      }

      // آماده‌سازی اطلاعات سفارش
      _prepareOrderData();

      // ذخیره سفارش در دیتابیس محلی
      _offlineOrderId = await _offlineOrderDataSource.saveOfflineOrder(
        orderRequest: _orderRequest,
        customerName: customerName,
        customerFamily: customerFamily,
        customerMobile: _mobileController.text,
        customerMobile2:
            _mobile2Controller.text.isNotEmpty ? _mobile2Controller.text : null,
        areaId: _selectedAreaId,
        areaName: _selectedAreaName,
        shippingCost: int.tryParse(_shippingCostController.text) ?? 0,
        discount: int.tryParse(_discountController.text) ?? 0,
        selectedServices: _selectedServices,
      );
    } catch (e) {}
  }

  // آپدیت سفارش محلی با اطلاعات سرور
  Future<void> _updateLocalOrderWithServerResponse(
    OrderResponse serverResponse,
  ) async {
    if (_offlineOrderId != null) {
      try {
        await _offlineOrderDataSource.updateOrderWithServerResponse(
          _offlineOrderId!,
          serverResponse,
        );
      } catch (e) {}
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
                        value:
                            serviceCubit, // Pass the cubit explicitly to this context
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
                                                              ? '${UtilFunctions.formatPrice(service.price)} ریال '
                                                              : '${UtilFunctions.formatPrice(service.price)} ریال ',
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
                                                    child:
                                                        service.inputMode ==
                                                                'count'
                                                            ? Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .end,
                                                              children: [
                                                                IconButton(
                                                                  icon: const Icon(
                                                                    Icons
                                                                        .remove_circle_outline,
                                                                  ),
                                                                  onPressed: () {
                                                                    if (count >
                                                                        0) {
                                                                      // Use modalSetState to update the UI of the modal
                                                                      modalSetState(() {
                                                                        _updateServiceCount(
                                                                          service
                                                                              .id,
                                                                          service
                                                                              .name,
                                                                          service
                                                                              .price,
                                                                          service
                                                                              .inputMode,
                                                                          count -
                                                                              1,
                                                                        );
                                                                        setState(
                                                                          () {},
                                                                        ); // Also update parent state
                                                                      });
                                                                    }
                                                                  },
                                                                ),
                                                                Text(
                                                                  count
                                                                      .toString(),
                                                                  style: const TextStyle(
                                                                    fontSize:
                                                                        16,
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
                                                                    // Use modalSetState to update the UI of the modal
                                                                    modalSetState(() {
                                                                      _updateServiceCount(
                                                                        service
                                                                            .id,
                                                                        service
                                                                            .name,
                                                                        service
                                                                            .price,
                                                                        service
                                                                            .inputMode,
                                                                        count +
                                                                            1,
                                                                      );
                                                                      setState(
                                                                        () {},
                                                                      ); // Also update parent state
                                                                    });
                                                                  },
                                                                ),
                                                              ],
                                                            )
                                                            : Column(
                                                              children: [
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    IconButton(
                                                                      icon: const Icon(
                                                                        Icons
                                                                            .remove_circle_outline,
                                                                      ),
                                                                      onPressed: () {
                                                                        if (count >
                                                                            0) {
                                                                          modalSetState(() {
                                                                            _updateServiceCount(
                                                                              service.id,
                                                                              service.name,
                                                                              service.price,
                                                                              service.inputMode,
                                                                              count -
                                                                                  1,
                                                                            );
                                                                            setState(
                                                                              () {},
                                                                            );
                                                                          });
                                                                        }
                                                                      },
                                                                    ),
                                                                    Text(
                                                                      count
                                                                          .toString(),
                                                                      style: const TextStyle(
                                                                        fontSize:
                                                                            16,
                                                                        fontWeight:
                                                                            FontWeight.bold,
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
                                                                            service.inputMode,
                                                                            count +
                                                                                1,
                                                                          );
                                                                          setState(
                                                                            () {},
                                                                          );
                                                                        });
                                                                      },
                                                                    ),
                                                                  ],
                                                                ),
                                                                if (count >
                                                                    0) ...[
                                                                  const SizedBox(
                                                                    height: 8,
                                                                  ),
                                                                  SizedBox(
                                                                    width: 80,
                                                                    child: TextField(
                                                                      controller: _serviceMeterControllers.putIfAbsent(
                                                                        service
                                                                            .id,
                                                                        () => TextEditingController(
                                                                          text:
                                                                              '1',
                                                                        ),
                                                                      ),
                                                                      decoration: const InputDecoration(
                                                                        labelText:
                                                                            'متر',
                                                                        contentPadding: EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              8,
                                                                          vertical:
                                                                              4,
                                                                        ),
                                                                        border:
                                                                            OutlineInputBorder(),
                                                                        isDense:
                                                                            true,
                                                                      ),
                                                                      keyboardType:
                                                                          TextInputType
                                                                              .number,
                                                                      inputFormatters: [
                                                                        FilteringTextInputFormatter
                                                                            .digitsOnly,
                                                                      ],
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: const TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                      ),
                                                                      onChanged: (
                                                                        value,
                                                                      ) {
                                                                        modalSetState(() {
                                                                          _updateServiceMeter(
                                                                            service.id,
                                                                            service.price,
                                                                          );
                                                                          setState(
                                                                            () {},
                                                                          );
                                                                        });
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              ],
                                                            ),
                                                  ),
                                                ],
                                              ),
                                              // User input description section
                                              if (count >
                                                  0) // Only show description field if service is selected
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
                                                                setState(
                                                                  () {},
                                                                ); // Also update parent state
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

  void _showCustomerSearchBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            height: MediaQuery.of(context).size.height * 0.9,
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
                        'انتخاب مشتری',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      // Add New Customer Button
                      ElevatedButton.icon(
                        onPressed: () {
                          // Show alert for adding new customer
                          _showAddNewCustomerAlert(context);
                        },
                        icon: const Icon(Icons.person_add, size: 18),
                        label: const Text(
                          'مشتری جدید',
                          style: TextStyle(fontSize: 12),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                // Search Fields
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: _customerIdController,
                        decoration: const InputDecoration(
                          labelText: 'شناسه',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _customerNameController,
                        decoration: const InputDecoration(
                          labelText: 'نام',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _customerFamilyController,
                        decoration: const InputDecoration(
                          labelText: 'نام خانوادگی',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _customerMobileController,
                        decoration: const InputDecoration(
                          labelText: 'شماره تماس',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        buttonText: 'جستجو',
                        onPress: () {
                          context.read<CustomerCubit>().serachCustomers(
                            _customerIdController.text,
                            _customerNameController.text,
                            _customerFamilyController.text,
                            _customerMobileController.text,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                // Results List
                Expanded(
                  child: BlocBuilder<CustomerCubit, CustomerState>(
                    bloc: context.read<CustomerCubit>(),
                    builder: (context, state) {
                      if (state.customerDataStatus is CustomerDataLoading) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 40,
                              child: CircularProgressIndicator(),
                            ),
                          ],
                        );
                      } else if (state.customerDataStatus
                          is CustomerDataCompleted) {
                        final customers =
                            (state.customerDataStatus as CustomerDataCompleted)
                                .response
                                .data;

                        // Show message if no customers found
                        if (customers.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.person_off,
                                  size: 64,
                                  color: Colors.grey.shade400,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'هیچ مشتری یافت نشد',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'می‌توانید از دکمه "مشتری جدید" در بالا استفاده کنید',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: customers.length,
                          itemBuilder: (context, index) {
                            final customer = customers[index];
                            return ListTile(
                              title: Text(customer.fullName ?? ''),
                              subtitle: Text(customer.mobile),
                              onTap: () {
                                setState(() {
                                  customerId = customer.id;
                                  _selectedCustomerName = customer.fullName;
                                  _selectedCustomerMobile = customer.mobile;
                                  _selectedCustomerAddress = customer.address;

                                  _selectedAreaId = customer.area.id;

                                  // Find area name for the selected area ID to update dropdown
                                  _findAreaNameForId();

                                  // یک بروزرسانی با تاخیر برای اطمینان از بازسازی dropdown
                                  Future.delayed(
                                    Duration(milliseconds: 100),
                                    () {
                                      setState(() {
                                        // بازسازی اجباری برای نمایش dropdown
                                      });
                                    },
                                  );

                                  _mobileController.text =
                                      customer.mobile ?? '';
                                  _mobile2Controller.text =
                                      customer.mobile2 ?? '';
                                  _addressController.text =
                                      customer.address ?? '';
                                });
                                Navigator.pop(context);
                              },
                            );
                          },
                        );
                      } else if (state.customerDataStatus
                          is CustomerDataError) {
                        return Center(
                          child: Text(
                            (state.customerDataStatus as CustomerDataError)
                                .error,
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      }
                      return const Center(child: Text('لطفا جستجو کنید'));
                    },
                  ),
                ),
              ],
            ),
          ),
    );
  }

  // Helper method to find area name for selected area ID
  void _findAreaNameForId() {
    if (_selectedAreaId != null) {
      final state = context.read<AreaCubit>().state;
      if (state.areaDataStatus is AreaDataCompleted) {
        final areas = (state.areaDataStatus as AreaDataCompleted).areas;

        for (var area in areas.data) {
          for (var child in area.children) {
            if (child.id == _selectedAreaId) {
              _selectedAreaName = child.name;

              // این تغییر باعث می‌شود dropdown بعد از انتخاب مشتری به درستی نمایش داده شود
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  // هیچ کاری انجام نمی‌دهیم، فقط setState می‌کنیم تا dropdown بازسازی شود
                });
              });

              return;
            }
          }
        }
      }
    }
  }

  // Show alert dialog for adding new customer
  void _showAddNewCustomerAlert(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.person_add, color: AppColors.primaryColor, size: 28),
              SizedBox(width: 10),
              Text('ثبت مشتری جدید', style: TextStyle(fontFamily: 'iranYekan')),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'کاربری یافت نشد. در صورت تمایل برای ثبت کاربر جدید همراه با سفارش، اطلاعات زیر را تکمیل کنید:',
              ),
              SizedBox(height: 16),
              Text(
                'نام: ${_customerNameController.text.isNotEmpty ? _customerNameController.text : 'نامشخص'}',
              ),
              Text(
                'نام خانوادگی: ${_customerFamilyController.text.isNotEmpty ? _customerFamilyController.text : 'نامشخص'}',
              ),
              Text(
                'موبایل: ${_customerMobileController.text.isNotEmpty ? _customerMobileController.text : 'نامشخص'}',
              ),
            ],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: Text('انصراف', style: TextStyle(fontSize: 16)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Close bottom sheet

                // Set the customer information from search fields
                setState(() {
                  customerId = null; // No existing customer ID
                  _selectedCustomerName =
                      _customerNameController.text.isNotEmpty
                          ? "${_customerNameController.text} ${_customerFamilyController.text}"
                          : null;
                  _selectedCustomerMobile =
                      _customerMobileController.text.isNotEmpty
                          ? _customerMobileController.text
                          : null;

                  // Show customer name and family fields
                  _showCustomerFields = true;

                  // Set the field values
                  _customerNameFieldController.text =
                      _customerNameController.text;
                  _customerFamilyFieldController.text =
                      _customerFamilyController.text;
                  _mobileController.text = _customerMobileController.text;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
              ),
              child: Text(
                'تایید',
                style: TextStyle(fontSize: 16, color: AppColors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAreaDropdown(BuildContext cotext) {
    return BlocBuilder<AreaCubit, AreaState>(
      builder: (context, state) {
        if (state.areaDataStatus is AreaDataLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state.areaDataStatus is AreaDataCompleted) {
          final areas = (state.areaDataStatus as AreaDataCompleted).areas;

          Map<String, int> areaMap = {};
          List<String> areaNames = [];

          for (var area in areas.data) {
            for (var child in area.children) {
              String areaFullName = "${child.name} (${area.name})";
              areaNames.add(areaFullName);
              areaMap[areaFullName] = child.id;
            }
          }

          // Find the current selection if any
          String? selected;
          if (_selectedAreaId != null) {
            for (var entry in areaMap.entries) {
              if (entry.value == _selectedAreaId) {
                selected = entry.key;
                break;
              }
            }

            // اگر selected هنوز null است، سعی می‌کنیم با استفاده از _selectedAreaName پیدا کنیم
            if (selected == null && _selectedAreaName != null) {
              for (var entry in areaMap.entries) {
                if (entry.key.startsWith(_selectedAreaName!)) {
                  selected = entry.key;
                  break;
                }
              }
            }
          }

          return Container(
            height: 70,
            margin: const EdgeInsets.symmetric(vertical: 16),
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
                if (value != null && areaMap.containsKey(value)) {
                  setState(() {
                    _selectedAreaId = areaMap[value];
                    // Extract just the area name without parent info
                    _selectedAreaName = value.split(" (").first;
                  });
                }
              },
            ),
          );
        } else if (state.areaDataStatus is AreaDataError) {
          return Center(
            child: Text(
              (state.areaDataStatus as AreaDataError).error,
              style: const TextStyle(color: Colors.red),
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }

  int _calculateTotal() {
    int servicesTotal = _selectedServices.fold<int>(
      0,
      (sum, service) => sum + (service['total'] as int),
    );
    int shippingCost = int.tryParse(_shippingCostController.text) ?? 0;
    int discount = int.tryParse(_discountController.text) ?? 0;
    return servicesTotal + shippingCost - discount;
  }

  void _prepareOrderData() {
    // Prepare data for order request
    _orderRequest.getDate = _receiveDate;
    _orderRequest.requestId =
        widget.requestId; // Use the passed requestId parameter
    _orderRequest.customerId = customerId;
    _orderRequest.mobile1 = _mobileController.text;
    _orderRequest.mobile2 =
        _mobile2Controller.text.isNotEmpty ? _mobile2Controller.text : null;
    _orderRequest.areaId = _selectedAreaId;
    _orderRequest.address = _addressController.text;
    _orderRequest.payStatus = _isPaid;

    // Add customer name and family if they are provided (for new customers)
    if (_showCustomerFields) {
      _orderRequest.customerName = _customerNameFieldController.text;
      _orderRequest.customerFamily = _customerFamilyFieldController.text;
    }

    // اضافه کردن موقعیت مکانی به درخواست سفارش
    if (_currentPosition != null) {
      _orderRequest.latitude = _currentPosition!['latitude'].toString();
      _orderRequest.longitude = _currentPosition!['longitude'].toString();
    }

    // Clear existing carpets to avoid duplicates
    _orderRequest.carpets.clear();

    // Add selected services/carpets
    for (var service in _selectedServices) {
      int? meter;

      // اگر سرویس دارای input_mode برابر count_meter است و مقدار متر دارد
      if (service['input_mode'] == 'count_meter' && service['meter'] != null) {
        meter = (service['meter'] as num).toInt();
      }

      _orderRequest.addCarpet(
        service['id'],
        service['count'],
        service['description'] ?? service['title'] ?? "",
        meter: meter,
      );
    }
  }

  // Show success dialog when order is completed
  void _showSuccessDialog(OrderResponse response) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 28),
              SizedBox(width: 10),
              Text('عملیات موفق', style: TextStyle(fontFamily: 'iranYekan')),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('سفارش با موفقیت ثبت شد.'),
              SizedBox(height: 8),
              Text('شماره سفارش: ${response.id}'),
              Text('مشتری: ${response.customer}'),
              Text('وضعیت: ${response.status.name}'),
            ],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Navigate to invoice page for printing
                Navigator.of(context).pop(); // Close dialog

                // Create invoice data from order information
                final invoiceData = _createInvoiceData(response);

                // Navigate to invoice page with the data
                Navigator.pushNamed(
                  context,
                  InvoicePage.routeName,
                  arguments: invoiceData,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
              ),
              child: Text(
                'پرینت',
                style: TextStyle(fontSize: 16, color: AppColors.white),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back to previous screen
              },

              child: Text('بستن', style: TextStyle(fontSize: 16)),
            ),
          ],
        );
      },
    );
  }

  // Create invoice data from order information
  InvoiceData _createInvoiceData(OrderResponse response) {
    // Get username from prefs (driver name)
    final PrefsOperator prefsOperator = locator();
    final username =
        (prefsOperator.getUsername() + " " + prefsOperator.getUserFamily()) ??
        'نامشخص';

    // Create service items for invoice
    List<InvoiceServiceItem> serviceItems = [];
    for (var service in _selectedServices) {
      String serviceName = service['title'];
      String description = service['description'] ?? '';

      // Add meter information to description if applicable
      if (service['input_mode'] == 'count_meter' && service['meter'] != null) {
        description =
            description.isEmpty
                ? 'متراژ: ${service['meter']} متر'
                : '$description - متراژ: ${service['meter']} متر';
      }

      serviceItems.add(
        InvoiceServiceItem(
          serviceName: serviceName,
          description: description,
          count: service['count'],
          unitPrice: service['price'],
          total: service['total'],
          meter:
              service['input_mode'] == 'count_meter' ? service['meter'] : null,
        ),
      );
    }

    // Calculate total
    int servicesTotal = _selectedServices.fold<int>(
      0,
      (sum, service) => sum + (service['total'] as int),
    );
    int shippingCost = response.transPrice ?? 0;
    int discount = int.tryParse(_discountController.text) ?? 0;
    int totalAmount = servicesTotal + shippingCost - discount;

    // Use customer name from new fields if available, otherwise use response
    String customerName = response.customer;
    if (_showCustomerFields && _customerNameFieldController.text.isNotEmpty) {
      customerName =
          "${_customerNameFieldController.text} ${_customerFamilyFieldController.text}";
    }

    return InvoiceData(
      orderId: response.id,
      customerName: customerName,
      driverName: username,
      customerAddress: response.area.name + " - " + response.address,
      customerPhone: _mobileController.text,
      receiveDate: response.getDate,
      deliveryDate: response.getDate,
      services: serviceItems,
      servicesTotal: servicesTotal,
      shippingCost: shippingCost,
      discount: discount,
      totalAmount: totalAmount,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InsertOrderCubit(locator()),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) {
              return CustomerCubit(locator());
            },
          ),
          BlocProvider(
            create: (context) {
              var areaCubit = AreaCubit(locator());
              areaCubit.getAreas();
              return areaCubit;
            },
          ),
          BlocProvider(
            create: (context) {
              var serviceCubit = ServiceCubit(locator());
              serviceCubit.getServices();
              return serviceCubit;
            },
          ),
        ],
        child: Builder(
          builder: (builderContext) {
            return _buildScaffold(builderContext);
          },
        ),
      ),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar2("ثبت سفارش جدید"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dates Section
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'تاریخ‌ها',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: () async {
                          final picked = await showPersianDatePicker(
                            context: context,
                            initialDate: Jalali.now(),
                            firstDate: Jalali(1390),
                            lastDate: Jalali(1415),
                          );
                          if (picked != null) {
                            setState(() {
                              _receiveDate =
                                  "${picked.year}/${picked.month}/${picked.day}";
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _receiveDate ?? 'تاریخ دریافت',
                                style: TextStyle(
                                  color:
                                      _receiveDate == null
                                          ? Colors.grey
                                          : Colors.black,
                                ),
                              ),
                              const Icon(Icons.calendar_today),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // وضعیت پرداخت
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Text(
                              'وضعیت پرداخت:',
                              style: TextStyle(fontSize: 14),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButton<bool>(
                                value: _isPaid,
                                isExpanded: true,
                                underline: const SizedBox(),
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() {
                                      _isPaid = value;
                                    });
                                  }
                                },
                                items: const [
                                  DropdownMenuItem(
                                    value: true,
                                    child: Text(
                                      'پرداخت شده',
                                      style: TextStyle(
                                        color: Colors.green,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: false,
                                    child: Text(
                                      'پرداخت نشده',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Customer Section
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'مشتری',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: () {
                          _showCustomerSearchBottomSheet(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _selectedCustomerName ?? 'انتخاب مشتری',
                                    style: TextStyle(
                                      color:
                                          _selectedCustomerName == null
                                              ? Colors.grey
                                              : Colors.black,
                                    ),
                                  ),
                                  if (_selectedCustomerMobile != null)
                                    Text(
                                      _selectedCustomerMobile!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                ],
                              ),
                              const Icon(Icons.person_search),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _mobileController,
                        decoration: const InputDecoration(
                          labelText: 'شماره موبایل',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _mobile2Controller,
                        decoration: const InputDecoration(
                          labelText: 'شماره موبایل ۲',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.phone,
                      ),
                      // Customer name and family fields (hidden by default)
                      if (_showCustomerFields) ...[
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _customerNameFieldController,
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
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _customerFamilyFieldController,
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
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Area Section
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'منطقه و آدرس',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildAreaDropdown(context),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _addressController,
                        decoration: const InputDecoration(
                          labelText: 'آدرس دقیق',
                          hintText: 'آدرس دقیق محل را وارد کنید',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.location_on),
                        ),
                        maxLines: 2,
                        textInputAction: TextInputAction.newline,
                        keyboardType: TextInputType.streetAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'لطفا آدرس را وارد کنید';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          setState(() {
                            _selectedCustomerAddress = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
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
                        const SizedBox(height: 12),
                        ..._selectedServices.map((service) {
                          String serviceText =
                              '${service['title']} (${service['count']} عدد';
                          if (service['input_mode'] == 'count_meter' &&
                              service['meter'] != null) {
                            serviceText += ' - ${service['meter']} متر';
                          }
                          serviceText += ')';

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(child: Text(serviceText)),
                                Text(
                                  '${UtilFunctions.formatPrice(service['total'])} ریال',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              /*          Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'هزینه‌ها',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _discountController,
                        decoration: const InputDecoration(
                          labelText: 'تخفیف',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),*/
              // Summary Section
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'خلاصه سفارش',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('مجموع هزینه سفارش:'),
                          Text(
                            '${UtilFunctions.formatPrice(_selectedServices.fold<int>(0, (sum, service) => sum + (service['total'] as int)))} ریال',
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('هزینه حمل و نقل:'),
                          Text(
                            '${_shippingCostController.text.isEmpty ? '0' : UtilFunctions.formatPrice(int.parse(_shippingCostController.text))} ریال',
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('تخفیف:'),
                          Text(
                            '${_discountController.text.isEmpty ? '0' : UtilFunctions.formatPrice(int.parse(_discountController.text))} ریال',
                          ),
                        ],
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'مبلغ قابل پرداخت:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${UtilFunctions.formatPrice(_calculateTotal())} ریال',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Submit Button section
              BlocBuilder<InsertOrderCubit, InsertOrderState>(
                builder: (context, state) {
                  if (state.insertOrderDataStatus is InsertOrderDataLoading) {
                    return Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: LoadingAnimationWidget.staggeredDotsWave(
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    );
                  }

                  return PrimaryButton(
                    buttonText: "ثبت سفارش",
                    onPress: () async {
                      if (_formKey.currentState!.validate()) {
                        // Additional validation for customer fields when visible
                        if (_showCustomerFields) {
                          if (_customerNameFieldController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('لطفا نام مشتری را وارد کنید'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          if (_customerFamilyFieldController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'لطفا نام خانوادگی مشتری را وارد کنید',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                        }

                        // ابتدا سفارش را محلی ذخیره کن
                        await _saveOrderLocally();

                        // سپس اطلاعات سفارش را آماده کن و به سرور ارسال کن
                        _prepareOrderData();
                        context.read<InsertOrderCubit>().submitOrder();
                      }
                    },
                  );
                },
              ),

              // Add a separate BlocListener for handling state changes
              BlocListener<InsertOrderCubit, InsertOrderState>(
                listener: (context, state) {
                  if (state.insertOrderDataStatus is InsertOrderDataCompleted) {
                    final orderResponse =
                        (state.insertOrderDataStatus
                                as InsertOrderDataCompleted)
                            .response;

                    // آپدیت سفارش محلی با اطلاعات سرور
                    _updateLocalOrderWithServerResponse(orderResponse);

                    _showSuccessDialog(orderResponse);
                  } else if (state.insertOrderDataStatus
                      is InsertOrderDataError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          (state.insertOrderDataStatus as InsertOrderDataError)
                              .error,
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  } else if (state.insertOrderDataStatus
                      is InsertOrderDataValidationError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          (state.insertOrderDataStatus
                                  as InsertOrderDataValidationError)
                              .error
                              .message,
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child:
                    SizedBox.shrink(), // Empty widget as we just need the listener
              ),

              // Add extra space at the bottom to ensure dropdowns have room when keyboard appears
              SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}
