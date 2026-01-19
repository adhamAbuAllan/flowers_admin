class OccasionModel {
  final int id;
  final String name;
  final int isActive;

  OccasionModel({required this.id, required this.name, required this.isActive});

  factory OccasionModel.fromJson(Map<String, dynamic> json) {
    return OccasionModel(
      id: json['id'],
      name: json['name'] ?? '',
      isActive: json['is_active'] ?? 0,
    );
  }
}
