import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_customer/data/models/customers_model.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_data_status.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_state.dart';

import '../../../../../common/recources/data_state.dart';
import '../../../domain/repository/customer_repository.dart';

class CustomerCubit extends Cubit<CustomerState> {
  final CustomerRepository _repository;

  CustomerCubit(this._repository)
    : super(CustomerState(customerDataStatus: CustomerDataInitial()));

  void getCustomers(pageNumber, customerId, name, family, mobile) async {
    emit(state.copyWith(newCustomerDataStatus: CustomerDataLoading()));

    DataState dataState = await _repository.getCustomers(
      pageNumber,
      customerId,
      name,
      family,
      mobile,
    );

    if (dataState is DataSuccess) {
      final CustomersModel response = dataState.data;

      emit(
        state.copyWith(newCustomerDataStatus: CustomerDataCompleted(response)),
      );
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(
          newCustomerDataStatus: CustomerDataError(dataState.error!),
        ),
      );
    } else {
      emit(state.copyWith(newCustomerDataStatus: CustomerDataInitial()));
    }
  }

  void serachCustomers(customerId, name, family, mobile) async {
    emit(state.copyWith(newCustomerDataStatus: CustomerDataLoading()));

    DataState dataState = await _repository.serachCustomers(
      customerId,
      name,
      family,
      mobile,
    );

    if (dataState is DataSuccess) {
      final CustomersModel response = dataState.data;

      emit(
        state.copyWith(newCustomerDataStatus: CustomerDataCompleted(response)),
      );
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(
          newCustomerDataStatus: CustomerDataError(dataState.error!),
        ),
      );
    } else {
      emit(state.copyWith(newCustomerDataStatus: CustomerDataInitial()));
    }
  }
}
