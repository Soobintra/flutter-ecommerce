import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/checkout_session.dart';

abstract class CheckoutRepository {
  Future<Either<Failure, CheckoutSession>> createCheckoutSession();
  Future<Either<Failure, String>> getPaymentStatus(String sessionId);
  Future<Either<Failure, void>> verifyPayment(int orderId);
  Future<Either<Failure, Map<String, dynamic>>> directCheckout();
}
