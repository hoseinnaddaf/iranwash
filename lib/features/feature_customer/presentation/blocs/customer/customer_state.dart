import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_data_status.dart';

class CustomerState {
  final CustomerDataStatus customerDataStatus;

  CustomerState({required this.customerDataStatus});

  CustomerState copyWith({CustomerDataStatus? newCustomerDataStatus}) {
    return CustomerState(
      customerDataStatus: newCustomerDataStatus ?? customerDataStatus,
    );
  }
}
