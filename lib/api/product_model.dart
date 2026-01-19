class ProductModel {
  final int id;
  final String name;
  final String description;
  final String price;
  final String media;
  final int isActive;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.media,
    required this.isActive,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? '',
      media: json['media'] ?? '',
      isActive: json['is_active'] ?? 0,
    );
  }
}
