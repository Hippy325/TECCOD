import 'package:flutter/material.dart';

enum OrderControllerState { initial, loading, success, error }

class OrderController extends StatelessWidget {
  final OrderControllerState state;
  final VoidCallback onSumbit;
  final String? error;

  const OrderController({
    super.key,
    required this.state,
    required this.onSumbit,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    if (state == OrderControllerState.success) {
      return Center(
        child: Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(50),
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 64),
        ),
      );
    }
    return Stack(
      children: [
        Opacity(
          opacity: state == OrderControllerState.loading ? 0.5 : 1.0,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [_sumbitButton(), _error()],
          ),
        ),
        if (state == OrderControllerState.loading)
          AbsorbPointer(
            absorbing: true,
            child: Container(color: Colors.transparent),
          ),
        if (state == OrderControllerState.loading)
          const Center(child: CircularProgressIndicator()),
      ],
    );
  }

  Widget _sumbitButton() {
    return Center(
      child: GestureDetector(
        onTap: () {
          onSumbit.call();
        },
        child: Container(
          padding: EdgeInsets.only(top: 8, left: 12, right: 12, bottom: 8),
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            "Заказать",
            style: TextStyle(fontSize: 24, fontWeight: .bold),
          ),
        ),
      ),
    );
  }

  Widget _error() {
    if (state == OrderControllerState.error || error != null) {
      return Container(
        margin: EdgeInsets.only(top: 8),
        child: Text(
          "Error: ${error}",
          style: TextStyle(fontSize: 14, fontWeight: .w600, color: Colors.red),
        ),
      );
    } else {
      return Container();
    }
  }
}
