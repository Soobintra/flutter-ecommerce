import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class LoadCartEvent extends CartEvent {
  const LoadCartEvent();
}

class AddToCartEvent extends CartEvent {
  final int productId;
  final int quantity;

  const AddToCartEvent({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object?> get props => [productId, quantity];
}

class UpdateCartItemEvent extends CartEvent {
  final int productId;
  final int quantity;

  const UpdateCartItemEvent({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object?> get props => [productId, quantity];
}

class RemoveFromCartEvent extends CartEvent {
  final int productId;

  const RemoveFromCartEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class RefreshCartEvent extends CartEvent {
  const RefreshCartEvent();
}

class ClearCartEvent extends CartEvent {
  const ClearCartEvent();
}
