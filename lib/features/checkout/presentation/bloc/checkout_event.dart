import 'package:equatable/equatable.dart';

abstract class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object?> get props => [];
}

class CreateCheckoutSessionEvent extends CheckoutEvent {
  const CreateCheckoutSessionEvent();
}

class VerifyPaymentEvent extends CheckoutEvent {
  final int orderId;
  final String sessionId;

  const VerifyPaymentEvent({required this.orderId, required this.sessionId});

  @override
  List<Object?> get props => [orderId, sessionId];
}

class DirectCheckoutEvent extends CheckoutEvent {
  const DirectCheckoutEvent();
}
