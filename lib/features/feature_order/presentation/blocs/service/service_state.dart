import 'package:iranwash/features/feature_order/presentation/blocs/service/service_data_status.dart';

class ServiceState {
  final ServiceDataStatus serviceDataStatus;

  ServiceState({required this.serviceDataStatus});

  ServiceState copyWith({ServiceDataStatus? newServiceDataStatus}) {
    return ServiceState(
      serviceDataStatus: newServiceDataStatus ?? serviceDataStatus,
    );
  }
}
