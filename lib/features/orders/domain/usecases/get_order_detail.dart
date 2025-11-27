import 'package:dartz/dartz.dart' hide Order;
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/order.dart';
import '../repositories/order_repository.dart';

class GetOrderDetail implements UseCase<Order, GetOrderDetailParams> {
  final OrderRepository repository;

  GetOrderDetail(this.repository);

  @override
  Future<Either<Failure, Order>> call(GetOrderDetailParams params) async {
    return await repository.getOrderById(params.orderId);
  }
}

class GetOrderDetailParams extends Equatable {
  final int orderId;

  const GetOrderDetailParams({required this.orderId});

  @override
  List<Object?> get props => [orderId];
}
