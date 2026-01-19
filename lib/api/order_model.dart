class OrderModel {
  final int id;
  final int userId;
  final int productId;
  final int cityId;
  final String address;
  final int orderStatusId;
  final String haveACardGift;
  final String deliveryTime;
  final String paymentMethod;
  final String createdAt;
  final String updatedAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.productId,
    required this.cityId,
    required this.address,
    required this.orderStatusId,
    required this.haveACardGift,
    required this.deliveryTime,
    required this.paymentMethod,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      userId: json['user_id'],
      productId: json['product_id'],
      cityId: json['city_id'],
      address: json['address'] ?? '',
      orderStatusId: json['order_status_id'],
      haveACardGift: json['have_a_card_gift'] ?? 'no',
      deliveryTime: json['delivery_time'] ?? '',
      paymentMethod: json['payment_method'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
