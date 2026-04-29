import 'package:iranwash/features/feature_order/presentation/blocs/area/area_data_status.dart';

class AreaState {
  final AreaDataStatus areaDataStatus;

  AreaState({required this.areaDataStatus});

  AreaState copyWith({AreaDataStatus? newAreaDataStatus}) {
    return AreaState(areaDataStatus: newAreaDataStatus ?? areaDataStatus);
  }
}
