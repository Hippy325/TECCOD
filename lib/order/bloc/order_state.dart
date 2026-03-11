part of 'order_bloc.dart';

abstract class OrderState extends Equatable {
  final Loading? loading;
  final String? error;

  OrderState({required this.loading, required this.error});

  @override
  List<Object?> get props => [loading, error];
}

enum Loading { loading }

class OrderInitial extends OrderState {
  OrderInitial({required super.loading, required super.error});
}

class OrderUpdated extends OrderState {
  OrderUpdated({required super.loading, required super.error});
}

class OrderSuccess extends OrderState {
  final Order order;

  OrderSuccess({
    required super.loading,
    required this.order,
    required super.error,
  });

  @override
  List<Object?> get props => [super.props, order];
}
