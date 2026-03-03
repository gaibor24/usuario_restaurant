// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'order_entity_response.dart';

class OrdersResponse {
  final List<OrderEntityResponse> history;

  OrdersResponse({required this.history});

  factory OrdersResponse.fromMap(Map<String, dynamic> map) {
    return OrdersResponse(
      history: List<OrderEntityResponse>.from(
        ((map['history'] ?? []) as List).map<OrderEntityResponse>(
          (x) => OrderEntityResponse.fromMap(x),
        ),
      ),
    );
  }
}
