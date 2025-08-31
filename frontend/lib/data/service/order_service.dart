import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/order.dart';

class OrderService {
  static const String baseUrl = 'http://127.0.0.1:8080';

  static Future<Order> getOrderById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Order.fromJson(jsonData);
      } else {
        throw Exception(
          'Failed to load order: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching order: $e');
    }
  }
}
