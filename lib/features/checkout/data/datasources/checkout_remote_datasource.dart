import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/checkout_models.dart';

abstract class CheckoutRemoteDataSource {
  Future<CheckoutSessionModel> createCheckoutSession();
  Future<String> getPaymentStatus(String sessionId);
  Future<void> verifyPayment(int orderId);
  Future<Map<String, dynamic>> directCheckout();
}

class CheckoutRemoteDataSourceImpl implements CheckoutRemoteDataSource {
  final ApiClient apiClient;

  CheckoutRemoteDataSourceImpl(this.apiClient);

  @override
  Future<CheckoutSessionModel> createCheckoutSession() async {
    try {
      final response = await apiClient.post(
        '${AppConstants.apiPrefix}/checkout/create-session',
      );

      if (response.data['success'] == true) {
        return CheckoutSessionModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to create checkout session',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String> getPaymentStatus(String sessionId) async {
    try {
      final response = await apiClient.get(
        '${AppConstants.apiPrefix}/checkout/payment-status',
        queryParameters: {'session_id': sessionId},
      );

      if (response.data['success'] == true) {
        return response.data['data'] as String;
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get payment status',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> verifyPayment(int orderId) async {
    try {
      final response = await apiClient.post(
        '${AppConstants.apiPrefix}/checkout/verify-payment/$orderId',
      );

      if (response.data['success'] != true) {
        throw ServerException(
          response.data['message'] ?? 'Failed to verify payment',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> directCheckout() async {
    try {
      final response = await apiClient.post(
        '${AppConstants.apiPrefix}/checkout/direct',
      );

      if (response.data['success'] == true) {
        return response.data['data'] as Map<String, dynamic>;
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to complete checkout',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
