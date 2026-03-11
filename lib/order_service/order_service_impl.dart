import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:teccod/order_service/models/api_exeption.dart';
import 'package:teccod/order_service/models/order.dart';
import 'package:teccod/order_service/order_service.dart';

class OrderServiceImpl implements OrderService {
  final http.Client _client;

  OrderServiceImpl({http.Client? client}) : _client = client ?? http.Client();

  Future<Order> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    final uri = Uri.parse('https://example.com/api/orders');

    try {
      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'userId': userId, 'serviceId': serviceId}),
          )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return Order.fromJson(body);
      }

      if (response.statusCode >= 400) {
        throw ApiException(
          body['message'] ?? 'Server error',
          statusCode: response.statusCode,
        );
      }

      throw ApiException('Unexpected server response');
    } on SocketException {
      throw ApiException('Нет интернет соединения');
    } on TimeoutException {
      throw ApiException('Превышено время ожидания запроса');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Неизвестная ошибка');
    }
  }
}
