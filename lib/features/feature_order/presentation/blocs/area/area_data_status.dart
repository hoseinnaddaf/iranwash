import 'package:iranwash/features/feature_order/data/model/area_model.dart';

abstract class AreaDataStatus {}

class AreaDataInitial extends AreaDataStatus {}

class AreaDataLoading extends AreaDataStatus {}

class AreaDataCompleted extends AreaDataStatus {
  final AreaModel areas;

  AreaDataCompleted(this.areas);
}

class AreaDataError extends AreaDataStatus {
  final String error;

  AreaDataError(this.error);
}
