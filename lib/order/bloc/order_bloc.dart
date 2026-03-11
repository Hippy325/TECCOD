import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teccod/order_service/models/order.dart';
import 'package:teccod/order_service/order_service.dart';
import 'package:teccod/utils/storage/storage.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  Loading? loading = null;
  String? error;
  final OrderService service;
  final Storage storage;

  OrderBloc({required this.service, required this.storage})
    : super(OrderInitial(loading: null, error: null)) {
    on<OrderOnSumbit>((event, emit) async {
      loading = Loading.loading;
      _updating(emit);
      loading = null;
      var userId = await storage.getUserId();
      if (userId != null) {
        try {
          var response = await service.createOrder(
            userId: userId,
            serviceId: 1234,
          );
          error = null;
          emit(OrderSuccess(loading: loading, order: response, error: error));
        } catch (e) {
          error = e.toString();
          _updating(emit);
        }
      } else {
        error = "Необходимо авторизоваться";
        _updating(emit);
      }
    });
  }

  _updating(Emitter<OrderState> emit) {
    emit(OrderUpdated(loading: loading, error: error));
  }
}
