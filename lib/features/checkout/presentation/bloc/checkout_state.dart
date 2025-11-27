import 'package:equatable/equatable.dart';
import '../../domain/entities/checkout_session.dart';

abstract class CheckoutState extends Equatable {
  const CheckoutState();

  @override
  List<Object?> get props => [];
}

class CheckoutInitial extends CheckoutState {
  const CheckoutInitial();
}

class CheckoutLoading extends CheckoutState {
  const CheckoutLoading();
}

class CheckoutSessionCreated extends CheckoutState {
  final CheckoutSession session;

  const CheckoutSessionCreated(this.session);

  @override
  List<Object?> get props => [session];
}

class CheckoutVerifying extends CheckoutState {
  const CheckoutVerifying();
}

class CheckoutSuccess extends CheckoutState {
  final String message;

  const CheckoutSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class CheckoutError extends CheckoutState {
  final String message;

  const CheckoutError(this.message);

  @override
  List<Object?> get props => [message];
}
