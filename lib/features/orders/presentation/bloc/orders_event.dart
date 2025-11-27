import 'package:equatable/equatable.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object?> get props => [];
}

class LoadOrdersEvent extends OrdersEvent {
  const LoadOrdersEvent();
}

class RefreshOrdersEvent extends OrdersEvent {
  const RefreshOrdersEvent();
}

class CreateOrderEvent extends OrdersEvent {
  const CreateOrderEvent();
}

class LoadOrderDetailEvent extends OrdersEvent {
  final int orderId;

  const LoadOrderDetailEvent(this.orderId);

  @override
  List<Object?> get props => [orderId];
}
