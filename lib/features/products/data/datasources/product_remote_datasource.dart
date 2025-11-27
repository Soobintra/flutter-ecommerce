import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<PageResponse<ProductModel>> getProducts({
    String? query,
    int? categoryId,
    int page = 0,
    int size = 10,
    String? sort,
  });
  
  Future<ProductModel> getProductById(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final ApiClient apiClient;

  ProductRemoteDataSourceImpl(this.apiClient);

  @override
  Future<PageResponse<ProductModel>> getProducts({
    String? query,
    int? categoryId,
    int page = 0,
    int size = 10,
    String? sort,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'size': size,
      };
      
      if (query != null && query.isNotEmpty) {
        queryParams['q'] = query;
      }
      
      if (categoryId != null) {
        queryParams['categoryId'] = categoryId;
      }

      final response = await apiClient.get(
        AppConstants.productsEndpoint,
        queryParameters: queryParams,
      );

      if (response.data['success'] == true) {
        return PageResponse.fromJson(
          response.data['data'],
          (json) => ProductModel.fromJson(json as Map<String, dynamic>),
        );
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get products',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await apiClient.get(
        '${AppConstants.productsEndpoint}/$id',
      );

      if (response.data['success'] == true) {
        return ProductModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get product',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
