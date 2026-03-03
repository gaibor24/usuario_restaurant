import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/entities/responses/orders/orders_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';

import '../entities/requests/orders/confirm_order_request.dart';

abstract class OrdersImplement {
  Future<Either<DataException, bool>> confirmOrder({
    required ConfirmOrderRequest request,
  });

  Future<Either<DataException, OrdersResponse>> getHistory();
}
