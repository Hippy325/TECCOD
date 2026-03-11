import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teccod/order/bloc/order_bloc.dart';
import 'package:teccod/order/widgets/order_widget.dart';
import 'package:teccod/order_service/order_service_impl.dart';
import 'package:teccod/utils/storage/storage_impl.dart';

class OrderPage extends StatelessWidget {
  const OrderPage();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          OrderBloc(service: OrderServiceImpl(), storage: StorageImpl()),
      child: OrderWidget(),
    );
  }
}
