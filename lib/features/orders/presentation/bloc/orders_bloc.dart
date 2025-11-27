import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/get_order_detail.dart';
import '../../domain/usecases/get_orders.dart';
import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final CreateOrder createOrder;
  final GetOrders getOrders;
  final GetOrderDetail getOrderDetail;

  OrdersBloc({
    required this.createOrder,
    required this.getOrders,
    required this.getOrderDetail,
  }) : super(const OrdersInitial()) {
    on<LoadOrdersEvent>(_onLoadOrders);
    on<RefreshOrdersEvent>(_onRefreshOrders);
    on<CreateOrderEvent>(_onCreateOrder);
    on<LoadOrderDetailEvent>(_onLoadOrderDetail);
  }

  Future<void> _onLoadOrders(
    LoadOrdersEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(const OrdersLoading());

    final result = await getOrders(NoParams());

    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (orders) => emit(OrdersLoaded(orders)),
    );
  }

  Future<void> _onRefreshOrders(
    RefreshOrdersEvent event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await getOrders(NoParams());

    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (orders) => emit(OrdersLoaded(orders)),
    );
  }

  Future<void> _onCreateOrder(
    CreateOrderEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(const OrderCreating());

    final result = await createOrder(NoParams());

    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (order) => emit(OrderCreated(order)),
    );
  }

  Future<void> _onLoadOrderDetail(
    LoadOrderDetailEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(const OrderDetailLoading());

    final result = await getOrderDetail(
      GetOrderDetailParams(orderId: event.orderId),
    );

    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (order) => emit(OrderDetailLoaded(order)),
    );
  }
}
