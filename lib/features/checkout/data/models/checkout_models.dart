import '../../domain/entities/checkout_session.dart';

class CheckoutSessionModel {
  final int orderId;
  final String sessionId;
  final String checkoutUrl;

  const CheckoutSessionModel({
    required this.orderId,
    required this.sessionId,
    required this.checkoutUrl,
  });

  factory CheckoutSessionModel.fromJson(Map<String, dynamic> json) {
    return CheckoutSessionModel(
      orderId: json['orderId'] as int,
      sessionId: json['sessionId'] as String,
      checkoutUrl: json['checkoutUrl'] as String,
    );
  }

  CheckoutSession toEntity() {
    return CheckoutSession(
      orderId: orderId,
      sessionId: sessionId,
      checkoutUrl: checkoutUrl,
    );
  }
}
