import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/checkout_session.dart';
import '../repositories/checkout_repository.dart';

class CreateCheckoutSession implements UseCase<CheckoutSession, NoParams> {
  final CheckoutRepository repository;

  CreateCheckoutSession(this.repository);

  @override
  Future<Either<Failure, CheckoutSession>> call(NoParams params) async {
    return await repository.createCheckoutSession();
  }
}

class GetPaymentStatus implements UseCase<String, String> {
  final CheckoutRepository repository;

  GetPaymentStatus(this.repository);

  @override
  Future<Either<Failure, String>> call(String sessionId) async {
    return await repository.getPaymentStatus(sessionId);
  }
}

class VerifyPayment implements UseCase<void, int> {
  final CheckoutRepository repository;

  VerifyPayment(this.repository);

  @override
  Future<Either<Failure, void>> call(int orderId) async {
    return await repository.verifyPayment(orderId);
  }
}

class DirectCheckout implements UseCase<Map<String, dynamic>, NoParams> {
  final CheckoutRepository repository;

  DirectCheckout(this.repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(NoParams params) async {
    return await repository.directCheckout();
  }
}
