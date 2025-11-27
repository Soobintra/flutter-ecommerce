import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<OrderModel> createOrder();
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> getOrderById(int id);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final ApiClient apiClient;

  OrderRemoteDataSourceImpl(this.apiClient);

  @override
  Future<OrderModel> createOrder() async {
    try {
      final response = await apiClient.post(
        AppConstants.ordersEndpoint,
      );

      if (response.data['success'] == true) {
        return OrderModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to create order',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final response = await apiClient.get(
        AppConstants.ordersEndpoint,
      );

      if (response.data['success'] == true) {
        final List<dynamic> ordersJson = response.data['data'];
        return ordersJson.map((json) => OrderModel.fromJson(json)).toList();
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get orders',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OrderModel> getOrderById(int id) async {
    try {
      final response = await apiClient.get(
        '${AppConstants.ordersEndpoint}/$id',
      );

      if (response.data['success'] == true) {
        return OrderModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get order',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
