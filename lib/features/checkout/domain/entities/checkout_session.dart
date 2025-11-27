import 'package:equatable/equatable.dart';

class CheckoutSession extends Equatable {
  final int orderId;
  final String sessionId;
  final String checkoutUrl;

  const CheckoutSession({
    required this.orderId,
    required this.sessionId,
    required this.checkoutUrl,
  });

  @override
  List<Object?> get props => [orderId, sessionId, checkoutUrl];
}
