import '../../../data/entities/responses/products/product_entity_response.dart';

class ProductEntityModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final String? imageUrl;

  ProductEntityModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.quantity = 1,
    this.imageUrl,
  });

  factory ProductEntityModel.fromMap(ProductEntityResponse response) {
    return ProductEntityModel(
      id: response.id,
      name: response.name,
      description: response.description,
      price: response.price,
      imageUrl: response.imageUrl,
    );
  }

  ProductEntityModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? quantity,
    String? imageUrl,
  }) {
    return ProductEntityModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
