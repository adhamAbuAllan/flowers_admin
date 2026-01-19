import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_constants.dart';
import 'order_model.dart';
import 'user_model.dart';
import 'product_model.dart';
import 'city_model.dart';
import 'gift_card_model.dart';
import 'occasion_model.dart';

class AdminApi {
  Future<List<OrderModel>> getHighPriorityOrders() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.highPriorityOrders),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => OrderModel.fromJson(json)).toList();
        } else {
          throw Exception(body['msg'] ?? 'Failed to load orders');
        }
      } else {
        throw Exception('Failed to load orders: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error connecting to server: $e');
    }
  }

  Future<List<OrderModel>> getAllHighPriorityOrders() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.allHighPriorityOrders),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => OrderModel.fromJson(json)).toList();
        } else {
          throw Exception(body['msg'] ?? 'Failed to load orders');
        }
      } else {
        throw Exception('Failed to load orders: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error connecting to server: $e');
    }
  }

  Future<List<OrderModel>> getOrdersMostNearbyDate() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.ordersMostNearbyDate),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => OrderModel.fromJson(json)).toList();
        } else {
          throw Exception(body['msg'] ?? 'Failed to load orders');
        }
      } else {
        throw Exception('Failed to load orders: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error connecting to server: $e');
    }
  }

  Future<List<OrderModel>> getOrdersByStatus(int statusId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.ordersByStatus}/$statusId'),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => OrderModel.fromJson(json)).toList();
        } else {
          throw Exception(body['msg'] ?? 'Failed to load orders');
        }
      } else {
        throw Exception('Failed to load orders: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error connecting to server: $e');
    }
  }

  Future<bool> updateOrderStatus(int orderId, int statusId) async {
    try {
      final response = await http.patch(
        Uri.parse(
          '${ApiConstants.updateOrderStatus}/$orderId?status_id=$statusId',
        ),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          return true;
        } else {
          throw Exception(body['msg'] ?? 'Failed to update order status');
        }
      } else {
        throw Exception(
          'Failed to update order status: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error connecting to server: $e');
    }
  }

  Future<UserModel> getUser(int id) async {
    try {
      final response = await http.get(Uri.parse('${ApiConstants.getUser}/$id'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          return UserModel.fromJson(body['data']);
        } else {
          throw Exception(body['msg']);
        }
      } else {
        throw Exception('Failed to load user');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<ProductModel> getProduct(int id) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.getProduct}/$id'),
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          return ProductModel.fromJson(body['data']);
        } else {
          throw Exception(body['msg']);
        }
      } else {
        throw Exception('Failed to load product');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<CityModel> getCity(int id) async {
    try {
      final response = await http.get(Uri.parse('${ApiConstants.getCity}/$id'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          return CityModel.fromJson(body['data']);
        } else {
          throw Exception(body['msg']);
        }
      } else {
        throw Exception('Failed to load city');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<GiftCardModel> getGiftCard(int orderId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.getGiftCard}/$orderId'),
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          return GiftCardModel.fromJson(body['data']);
        } else {
          throw Exception(body['msg'] ?? 'Failed to load gift card');
        }
      } else {
        throw Exception('Failed to load gift card: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<OccasionModel>> getOccasions() async {
    try {
      final response = await http.get(Uri.parse(ApiConstants.getOccasions));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          final List<dynamic> data = body['data'];
          return data.map((json) => OccasionModel.fromJson(json)).toList();
        } else {
          throw Exception(body['msg']);
        }
      } else {
        throw Exception('Failed to load occasions');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<ProductModel> addProduct({
    required String name,
    required String description,
    required String price,
    required String imagePath,
  }) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiConstants.addProduct),
      );
      request.fields['name'] = name;
      request.fields['description'] = description;
      request.fields['price'] = price;

      request.files.add(await http.MultipartFile.fromPath('media', imagePath));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        if (body['status'] == true) {
          return ProductModel.fromJson(body['data']);
        } else {
          throw Exception(body['msg']);
        }
      } else {
        throw Exception('Failed to add product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<bool> addOccasionProduct({
    required int productId,
    required int occasionId,
    required int priority,
  }) async {
    try {
      final uri = Uri.parse(ApiConstants.addOccasionProduct).replace(
        queryParameters: {
          'product_id': productId.toString(),
          'occasion_id': occasionId.toString(),
          'priority': priority.toString(),
        },
      );

      final response = await http.get(
        uri,
      ); // Based on user provided URL structure
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = json.decode(response.body);
        return body['status'] == true;
      } else {
        throw Exception('Failed to associate product with occasion');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
