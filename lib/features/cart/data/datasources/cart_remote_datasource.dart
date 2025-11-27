import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/cart_model.dart';

abstract class CartRemoteDataSource {
  Future<CartModel> getCart();
  Future<CartModel> addToCart({required int productId, required int quantity});
  Future<CartModel> updateCartItem({required int productId, required int quantity});
  Future<CartModel> removeFromCart(int productId);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final ApiClient apiClient;

  CartRemoteDataSourceImpl(this.apiClient);

  @override
  Future<CartModel> getCart() async {
    try {
      final response = await apiClient.get(
        AppConstants.cartEndpoint,
      );

      if (response.data['success'] == true) {
        return CartModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get cart',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CartModel> addToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      final response = await apiClient.post(
        '${AppConstants.cartEndpoint}/items',
        data: {
          'productId': productId,
          'quantity': quantity,
        },
      );

      if (response.data['success'] == true) {
        return CartModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to add to cart',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CartModel> updateCartItem({
    required int productId,
    required int quantity,
  }) async {
    try {
      final response = await apiClient.put(
        '${AppConstants.cartEndpoint}/items',
        data: {
          'productId': productId,
          'quantity': quantity,
        },
      );

      if (response.data['success'] == true) {
        return CartModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to update cart',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CartModel> removeFromCart(int productId) async {
    try {
      final response = await apiClient.delete(
        '${AppConstants.cartEndpoint}/items/$productId',
      );

      if (response.data['success'] == true) {
        return CartModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to remove from cart',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
