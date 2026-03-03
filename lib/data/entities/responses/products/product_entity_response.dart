// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProductEntityResponse {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? imageUrl;

  ProductEntityResponse({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
  });

  factory ProductEntityResponse.fromMap(Map<String, dynamic> map) {
    return ProductEntityResponse(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: double.tryParse((map['price'] ?? '').toString()) ?? 0,
      imageUrl: map['image_url'] ?? map['imageUrl'] ?? '',
    );
  }
}
