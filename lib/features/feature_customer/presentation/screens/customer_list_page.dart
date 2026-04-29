import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/common/widgets/custom_appbar.dart';
import 'package:iranwash/common/widgets/custom_error_alert_dialog.dart';
import 'package:iranwash/common/widgets/primary_button.dart';
import 'package:iranwash/config/app_colors.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/core/utils/util_functions.dart';
import 'package:iranwash/features/feature_customer/data/models/customers_model.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_cubit.dart';
import 'package:iranwash/locator.dart';

import '../blocs/customer/customer_data_status.dart';
import '../blocs/customer/customer_state.dart';

class CustomerListPage extends StatefulWidget {
  static const routeName = "/customers";
  const CustomerListPage({super.key});

  @override
  State<CustomerListPage> createState() => _CustomerListPageState();
}

class _CustomerListPageState extends State<CustomerListPage> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;
  late final CustomerCubit _cubit;
  List<Customer> _allCustomers = [];
  bool _isDataFinished = false;
  bool _isTableView = false; // Default view is card
  bool _isOnline = true; // Default is online
  // برای کنترل subscription ها
  late final StreamSubscription? _connectivitySubscription;

  // Filter variables
  String? _customerId;
  String? _customerName;
  String? _customerFamily;
  String? _customerMobile;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _cubit = CustomerCubit(locator());
    _checkConnectivity();
    _scrollController.addListener(_onScroll);
  }

  Future<void> _checkConnectivity() async {
    final networkInfo = locator<NetworkInfo>();

    // Check initial connectivity
    _isOnline = await networkInfo.isConnected;

    // Listen for connectivity changes
    _connectivitySubscription = networkInfo.onConnectionChange.listen((
      isConnected,
    ) {
      if (mounted) {
        setState(() {
          _isOnline = isConnected;
          if (_allCustomers.isEmpty) {
            _loadCustomers();
          }
        });
      }
    });

    // Load initial data
    _loadCustomers();
  }

  void _loadCustomers() {
    _cubit.getCustomers(
      _currentPage,
      _customerId,
      _customerName,
      _customerFamily,
      _customerMobile,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (!_isDataFinished && _isOnline) {
        _currentPage++;
        _cubit.getCustomers(
          _currentPage,
          _customerId,
          _customerName,
          _customerFamily,
          _customerMobile,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('اطلاعات بیشتری موجود نیست'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _scrollToNewItems(int previousLength) {
    if (_scrollController.hasClients) {
      final itemHeight = 56.0;
      final targetPosition = previousLength * itemHeight;
      _scrollController.animateTo(
        targetPosition,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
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
                    'فیلتر مشتریان',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  // Customer ID
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'شناسه مشتری',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _customerId = value;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Customer Name
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'نام مشتری',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _customerName = value;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Customer Family
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'نام خانوادگی مشتری',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _customerFamily = value;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Customer Mobile
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'موبایل مشتری',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _customerMobile = value;
                    },
                  ),
                  const SizedBox(height: 24),

                  PrimaryButton(
                    buttonText: 'اعمال فیلتر',
                    onPress: () {
                      setState(() {
                        _currentPage = 1;
                        _allCustomers = [];
                        _isDataFinished = false;
                      });
                      _cubit.getCustomers(
                        1,
                        _customerId,
                        _customerName,
                        _customerFamily,
                        _customerMobile,
                      );
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
    );
  }

  // Card view widget for a customer
  Widget _buildCustomerCard(Customer customer, int index) {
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
                    customer.fullName ?? 'بدون نام',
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
                    "مشتری #${customer.id}",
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
            _buildInfoRow(Icons.phone, 'تلفن:', customer.tell ?? 'ندارد'),
            _buildInfoRow(Icons.phone_android, 'موبایل:', customer.mobile),
            if (customer.mobile2 != null && customer.mobile2!.isNotEmpty)
              _buildInfoRow(
                Icons.phone_android,
                'موبایل ۲:',
                customer.mobile2!,
              ),
            _buildInfoRow(Icons.location_on, 'آدرس:', customer.address),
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

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: CustomAppbar("مشتریان", onPressed: _showFilterBottomSheet),
        body: Column(
          children: [
            // Offline indicator banner when not connected
            if (!_isOnline)
              Container(
                width: double.infinity,
                color: Colors.orange.shade100,
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 16,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.wifi_off,
                      color: Colors.orange.shade800,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'شما در حالت آفلاین هستید. اطلاعات نمایش داده شده از حافظه محلی دستگاه است.',
                        style: TextStyle(
                          color: Colors.orange.shade800,
                          fontSize: 12,
                          fontFamily: 'iranYekan',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Loading indicator at top when fetching more data
            BlocBuilder<CustomerCubit, CustomerState>(
              builder: (context, state) {
                if (state.customerDataStatus is CustomerDataLoading &&
                    _allCustomers.isNotEmpty) {
                  return Container(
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
                            'در حال دریافت مشتریان بیشتر...',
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
                  );
                }
                return const SizedBox.shrink();
              },
            ),

            // Main content
            Expanded(
              child: BlocConsumer<CustomerCubit, CustomerState>(
                listener: (context, state) {
                  if (state.customerDataStatus is CustomerDataError) {
                    final CustomerDataError errorState =
                        state.customerDataStatus as CustomerDataError;
                    List<String> errors = [errorState.error];
                    UtilFunctions().showCustomErrorAlertDialog(context, errors);
                  } else if (state.customerDataStatus
                      is CustomerDataCompleted) {
                    final CustomerDataCompleted completedState =
                        state.customerDataStatus as CustomerDataCompleted;
                    final CustomersModel response = completedState.response;

                    setState(() {
                      if (_currentPage == 1) {
                        _allCustomers = response.data;
                      } else {
                        final previousLength = _allCustomers.length;
                        _allCustomers.addAll(response.data);
                        Future.delayed(const Duration(milliseconds: 100), () {
                          _scrollToNewItems(previousLength);
                        });
                      }
                      _isDataFinished = response.nextPageUrl == null;
                    });
                  }
                },
                builder: (context, state) {
                  if (state.customerDataStatus is CustomerDataLoading &&
                      _allCustomers.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (_allCustomers.isEmpty &&
                      !(state.customerDataStatus is CustomerDataLoading)) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isOnline ? Icons.person_off : Icons.wifi_off,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _isOnline
                                ? 'هیچ مشتری یافت نشد'
                                : 'در حالت آفلاین، داده‌ای در حافظه محلی دستگاه ذخیره نشده است',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                              fontFamily: 'iranYekan',
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (!_isOnline)
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                'به محض اتصال به اینترنت، اطلاعات دریافت و ذخیره خواهند شد',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade500,
                                  fontFamily: 'iranYekan',
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      // View toggle button
                     /* Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Text(
                              'نمایش به صورت:',
                              style: TextStyle(
                                fontFamily: 'iranYekan',
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 8),
                            ToggleButtons(
                              borderRadius: BorderRadius.circular(8),
                              selectedBorderColor: AppColors.primaryColor,
                              selectedColor: AppColors.white,
                              fillColor: AppColors.primaryColor,
                              color: AppColors.gray500,
                              constraints: const BoxConstraints(
                                minHeight: 36,
                                minWidth: 72,
                              ),
                              isSelected: [_isTableView, !_isTableView],
                              onPressed: (index) {
                                setState(() {
                                  _isTableView = index == 0;
                                });
                              },
                              children: const [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Row(
                                    children: [
                                      Icon(Icons.table_chart, size: 16),
                                      SizedBox(width: 4),
                                      Text(
                                        'جدول',
                                        style: TextStyle(
                                          fontFamily: 'iranYekan',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Row(
                                    children: [
                                      Icon(Icons.credit_card, size: 16),
                                      SizedBox(width: 4),
                                      Text(
                                        'کارت',
                                        style: TextStyle(
                                          fontFamily: 'iranYekan',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),*/

                      // Content based on view type
                      Expanded(
                        child:
                            _isTableView
                                ? SingleChildScrollView(
                                  controller: _scrollController,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        minWidth:
                                            MediaQuery.of(context).size.width,
                                      ),
                                      child: DataTable(
                                        columns: const [
                                          DataColumn(
                                            label: Text(
                                              'ردیف',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: Text(
                                              'نام',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: Text(
                                              'تلفن',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: Text(
                                              'موبایل',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: Text(
                                              'موبایل ۲',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: Text(
                                              'آدرس',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                        rows: [
                                          ...List<DataRow>.generate(
                                            _allCustomers.length,
                                            (index) {
                                              final customer =
                                                  _allCustomers[index];
                                              return DataRow(
                                                key: ValueKey(customer.id),
                                                cells: [
                                                  DataCell(
                                                    Text(
                                                      (index + 1).toString(),
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Text(
                                                      customer.fullName ?? '',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Text(
                                                      customer.tell ?? '',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Text(
                                                      customer.mobile,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Text(
                                                      customer.mobile2 ?? '',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Text(
                                                      customer.address,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                          if (state.customerDataStatus
                                                  is CustomerDataLoading &&
                                              _allCustomers.isNotEmpty)
                                            DataRow(
                                              cells: List.generate(
                                                6, // Only 6 columns in this table
                                                (index) => DataCell(
                                                  index == 0
                                                      ? const SizedBox(
                                                        width: 20,
                                                        height: 20,
                                                        child:
                                                            CircularProgressIndicator(
                                                              strokeWidth: 2,
                                                            ),
                                                      )
                                                      : const SizedBox(),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                                : ListView.builder(
                                  controller: _scrollController,
                                  itemCount:
                                      _allCustomers.length +
                                      (state.customerDataStatus
                                              is CustomerDataLoading
                                          ? 1
                                          : 0),
                                  itemBuilder: (context, index) {
                                    if (index == _allCustomers.length) {
                                      // Loading indicator at the end
                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 16,
                                        ),
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryColorLight,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.1,
                                              ),
                                              blurRadius: 8,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              width: 36,
                                              height: 36,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 4,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                      Color
                                                    >(AppColors.primaryColor),
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            Text(
                                              'در حال دریافت مشتریان بیشتر...',
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.primaryColor,
                                                fontFamily: 'iranYekan',
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'لطفا منتظر بمانید',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: AppColors.gray400,
                                                fontFamily: 'iranYekan',
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                    return _buildCustomerCard(
                                      _allCustomers[index],
                                      index,
                                    );
                                  },
                                ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
