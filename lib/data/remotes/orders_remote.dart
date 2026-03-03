import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/api/end_points_constants.dart';
import 'package:mobile_app/data/entities/requests/orders/confirm_order_request.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/implements/orders_implement.dart';
import 'package:mobile_app/data/remotes/api_remote.dart';

import '../entities/responses/orders/orders_response.dart';

class OrdersRemote extends OrdersImplement {
  @override
  Future<Either<DataException, bool>> confirmOrder({
    required ConfirmOrderRequest request,
  }) async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.createOrder,
      method: HttpMethod.POST,
      body: request.toMap(),
      fromMap: (_) => true,
    );

    return response;
  }

  @override
  Future<Either<DataException, OrdersResponse>> getHistory() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.ordersUser,
      method: HttpMethod.GET,
      fromMap: OrdersResponse.fromMap,
    );

    return response;
  }
}
