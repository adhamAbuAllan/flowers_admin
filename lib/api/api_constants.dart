class ApiConstants {
  static const String baseUrl = 'http://192.168.2.4:8001/api';

  static const String storageUrl = 'http://192.168.2.4:8001/storage';

  // Orders
  static const String highPriorityOrders = '$baseUrl/orders/high-priority';
  static const String allHighPriorityOrders =
      '$baseUrl/get/all-orders-with-high-priority';
  static const String ordersMostNearbyDate =
      '$baseUrl/get/orders-most-nearby-date';
  static const String ordersByStatus = '$baseUrl/get/orders-by-status';
  static const String updateOrderStatus = '$baseUrl/update/order-status';

  static const String getUser = '$baseUrl/get/user';
  static const String getProduct = '$baseUrl/get/product';
  static const String getCity = '$baseUrl/get/city';
  static const String getGiftCard = '$baseUrl/get/gift-card';

  // Products & Occasions
  static const String addProduct = '$baseUrl/add/product';
  static const String getOccasions = '$baseUrl/seed/get/occasions';
  static const String addOccasionProduct = '$baseUrl/seed/add/occasion-product';
}
