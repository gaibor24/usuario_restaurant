import '../../../data/entities/responses/orders/orders_response.dart';
import 'order_entity_model.dart';

class OrdersModel {
  final List<OrderEntityModel> history;

  OrdersModel({required this.history});

  factory OrdersModel.fromMap(OrdersResponse response) {
    return OrdersModel(
      history: List<OrderEntityModel>.from(
        response.history.map<OrderEntityModel>(
          (x) => OrderEntityModel.fromMap(x),
        ),
      ),
    );
  }
}
