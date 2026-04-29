import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/features/feature_order/data/api_provider/order_api_provider.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/order_local_datasource.dart';
import 'package:iranwash/features/feature_order/data/model/area_model.dart';
import 'package:iranwash/features/feature_order/data/model/insert_order_validation_model.dart';
import 'package:iranwash/features/feature_order/data/model/order_deliver_response.dart';
import 'package:iranwash/features/feature_order/data/model/order_detail_model.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart';
import 'package:iranwash/features/feature_order/data/model/service_model.dart';

import '../../../../common/recources/data_state.dart';
import '../../../../core/error_handling/app_exception.dart';
import '../../../../core/error_handling/check_exceptions.dart';
import '../../../feature_request/data/models/requests_model.dart';

class OrderRepository {
  final OrderApiProvider apiProvider;
  final OrderLocalDataSource? localDataSource;

  OrderRepository(this.apiProvider, {this.localDataSource});

  Future<DataState> getOrdersNew(
    pageNumber,
    orderId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    try {
      Response response = await apiProvider.getOrdersNew(
        pageNumber,
        orderId,
        date,
        customer_name,
        latitude: latitude,
        longitude: longitude,
      );

      print("response : " + response.data.toString());

      final OrdersModel model = OrdersModel.fromJson(response.data);

      if (localDataSource != null && model.data.isNotEmpty) {
        try {
          /*debugPrint(
            'شروع ذخیره‌سازی ${model.data.length} سفارش در دیتابیس محلی',
          );*/
          await localDataSource!.saveOrders(model, 'new');
          // debugPrint('ذخیره‌سازی سفارش‌ها در دیتابیس محلی با موفقیت انجام شد');
        } catch (e) {
          //  debugPrint('خطا در ذخیره سفارش‌ها در دیتابیس محلی: $e');
          // حتی در صورت خطا در ذخیره‌سازی، داده‌ها را برمی‌گردانیم
        }
      }

      return DataSuccess(model);
    } on AppException catch (e) {
      print("AppException in getOrdersNew: $e");
      return await CheckExceptions.getError(e);
    } catch (e) {
      print("General Exception in getOrdersNew: $e");
      return DataFailed("خطا در دریافت سفارشات: $e");
    }
  }

  Future<DataState> getOrdersReady(
    pageNumber,
    orderId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    try {
      Response response = await apiProvider.getOrdersReady(
        pageNumber,
        orderId,
        date,
        customer_name,
        latitude: latitude,
        longitude: longitude,
      );

      final OrdersModel model = OrdersModel.fromJson(response.data);

      // اگر سرویس محلی تعریف شده باشد، داده‌ها را ذخیره می‌کنیم
      if (localDataSource != null && model.data.isNotEmpty) {
        try {
          /*  debugPrint(
            'شروع ذخیره‌سازی ${model.data.length} سفارش آماده در دیتابیس محلی',
          );*/
          await localDataSource!.saveOrders(model, 'ready');
          /*  debugPrint(
            'ذخیره‌سازی سفارش‌های آماده در دیتابیس محلی با موفقیت انجام شد',
          );*/
        } catch (e) {
          //   debugPrint('خطا در ذخیره سفارش‌های آماده در دیتابیس محلی: $e');
          // حتی در صورت خطا در ذخیره‌سازی، داده‌ها را برمی‌گردانیم
        }
      }

      return DataSuccess(model);
    } on AppException catch (e) {
      return await CheckExceptions.getError(e);
    }
  }

  Future<DataState> getAreas() async {
    try {
      Response response = await apiProvider.getAreas();

      final AreaModel model = AreaModel.fromJson(response.data);
      return DataSuccess(model);
    } on AppException catch (e) {
      return await CheckExceptions.getError(e);
    }
  }

  Future<DataState> getServices() async {
    try {
      Response response = await apiProvider.getCarpets();

      final ServiceModel model = ServiceModel.fromJson(response.data);
      return DataSuccess(model);
    } on AppException catch (e) {
      return await CheckExceptions.getError(e);
    }
  }

  Future<DataState> submitOrder(String jsonData) async {
    try {
      Response response = await apiProvider.submitOrder(jsonData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final OrderResponse model = OrderResponse.fromJson(response.data);
        return DataSuccess(model);
      } else if (response.statusCode == 422) {
        final InsertOrderValidationModel validationModel =
            InsertOrderValidationModel.fromJson(response.data);
        return DataFailedValidation(validationModel);
      } else {
        final result = await CheckExceptions.response(response);
        return DataFailed(result.toString());
      }
    } on AppException catch (e) {
      return await CheckExceptions.getError(e);
    }
  }

  Future<DataState> deliverOrder(int orderId) async {
    try {
      Response response = await apiProvider.deliverOrder(orderId);

      if (response.statusCode == 200) {
        final OrderDeliverResponse model = OrderDeliverResponse.fromJson(
          response.data,
        );
        return DataSuccess(model);
      } else if (response.statusCode == 422) {
        return DataFailedValidation({
          "message": "خطا در تایید تحویل سفارش. لطفا دوباره تلاش کنید.",
        });
      } else {
        final result = await CheckExceptions.response(response);
        return DataFailed(result.toString());
      }
    } on AppException catch (e) {
      return await CheckExceptions.getError(e);
    }
  }

  // دریافت جزئیات سفارش
  Future<DataState> getOrderDetail(int orderId) async {
    try {
      Response response = await apiProvider.getOrderDetail(orderId);

      if (response.statusCode == 200) {
        final OrderDetailModel orderDetail = OrderDetailModel.fromJson(
          response.data,
        );
        return DataSuccess(orderDetail);
      } else if (response.statusCode == 404) {
        return DataFailed("سفارش مورد نظر یافت نشد");
      } else {
        final result = await CheckExceptions.response(response);
        return DataFailed(result.toString());
      }
    } on AppException catch (e) {
      return await CheckExceptions.getError(e);
    }
  }
}
