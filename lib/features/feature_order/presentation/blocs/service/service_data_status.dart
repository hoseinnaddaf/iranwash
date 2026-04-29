import 'package:iranwash/features/feature_order/data/model/service_model.dart';

abstract class ServiceDataStatus {}

class ServiceDataInitial extends ServiceDataStatus {}

class ServiceDataLoading extends ServiceDataStatus {}

class ServiceDataCompleted extends ServiceDataStatus {
  final ServiceModel services;

  ServiceDataCompleted(this.services);
}

class ServiceDataError extends ServiceDataStatus {
  final String error;

  ServiceDataError(this.error);
}
