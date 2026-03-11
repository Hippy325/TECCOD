import 'package:teccod/order_service/models/order.dart';

abstract class OrderService {
  Future<Order> createOrder({required int userId, required int serviceId});
}
