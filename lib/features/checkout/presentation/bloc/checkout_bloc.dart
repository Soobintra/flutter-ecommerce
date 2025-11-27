import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/checkout_usecases.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final CreateCheckoutSession createCheckoutSession;
  final GetPaymentStatus getPaymentStatus;
  final VerifyPayment verifyPayment;
  final DirectCheckout directCheckout;

  CheckoutBloc({
    required this.createCheckoutSession,
    required this.getPaymentStatus,
    required this.verifyPayment,
    required this.directCheckout,
  }) : super(const CheckoutInitial()) {
    on<CreateCheckoutSessionEvent>(_onCreateCheckoutSession);
    on<VerifyPaymentEvent>(_onVerifyPayment);
    on<DirectCheckoutEvent>(_onDirectCheckout);
  }

  Future<void> _onCreateCheckoutSession(
    CreateCheckoutSessionEvent event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(const CheckoutLoading());

    final result = await createCheckoutSession(NoParams());

    result.fold(
      (failure) => emit(CheckoutError(failure.message)),
      (session) => emit(CheckoutSessionCreated(session)),
    );
  }

  Future<void> _onDirectCheckout(
    DirectCheckoutEvent event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(const CheckoutLoading());

    final result = await directCheckout(NoParams());

    result.fold((failure) => emit(CheckoutError(failure.message)), (orderData) {
      final orderId = orderData['id'];
      emit(
        CheckoutSuccess('Order #$orderId created and confirmed successfully!'),
      );
    });
  }

  Future<void> _onVerifyPayment(
    VerifyPaymentEvent event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(const CheckoutVerifying());

    // First check payment status
    final statusResult = await getPaymentStatus(event.sessionId);

    await statusResult.fold(
      (failure) async => emit(CheckoutError(failure.message)),
      (status) async {
        if (status == 'paid') {
          // Verify and confirm the order
          final verifyResult = await verifyPayment(event.orderId);
          verifyResult.fold(
            (failure) => emit(CheckoutError(failure.message)),
            (_) => emit(
              const CheckoutSuccess('Payment verified! Order confirmed.'),
            ),
          );
        } else {
          emit(CheckoutError('Payment not completed. Status: $status'));
        }
      },
    );
  }
}
