// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:mobile_app/data/entities/responses/products/product_entity_response.dart';

class ProductCategoryEntityResponse {
  final String name;
  final List<ProductEntityResponse> products;

  ProductCategoryEntityResponse({required this.name, required this.products});

  factory ProductCategoryEntityResponse.fromMap(Map<String, dynamic> map) {
    return ProductCategoryEntityResponse(
      name: map['category'] ?? '',
      products: List<ProductEntityResponse>.from(
        (map['products'] as List).map<ProductEntityResponse>(
          (x) => ProductEntityResponse.fromMap(x),
        ),
      ),
    );
  }
}
