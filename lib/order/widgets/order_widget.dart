import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teccod/order/bloc/order_bloc.dart';
import 'package:teccod/order/widgets/order_controller.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({super.key});

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          return SafeArea(
            child: OrderController(
              state: _controllerState(state),
              onSumbit: () {
                context.read<OrderBloc>().add(OrderOnSumbit());
              },
              error: state.error,
            ),
          );
        },
      ),
    );
  }

  OrderControllerState _controllerState(OrderState state) {
    if (state is OrderSuccess) {
      return OrderControllerState.success;
    }
    if (state.loading == Loading.loading) {
      return OrderControllerState.loading;
    }
    if (state.error != null) {
      return OrderControllerState.error;
    }
    return OrderControllerState.initial;
  }
}
