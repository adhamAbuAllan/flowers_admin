class CityModel {
  final int id;
  final String name;
  final String deliveryFee;
  final int isActive;

  CityModel({
    required this.id,
    required this.name,
    required this.deliveryFee,
    required this.isActive,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'] ?? '',
      deliveryFee: json['delivery_fee'] ?? '',
      isActive: json['is_active'] ?? 0,
    );
  }
}
