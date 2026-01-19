class GiftCardModel {
  final int id;
  final int orderId;
  final String message;

  GiftCardModel({
    required this.id,
    required this.orderId,
    required this.message,
  });

  factory GiftCardModel.fromJson(Map<String, dynamic> json) {
    return GiftCardModel(
      id: json['id'],
      orderId: json['order_id'],
      message: json['message'] ?? '',
    );
  }
}
