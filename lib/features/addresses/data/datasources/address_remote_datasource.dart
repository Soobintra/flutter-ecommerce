import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/address_model.dart';

abstract class AddressRemoteDataSource {
  Future<List<AddressModel>> getAddresses();
  Future<AddressModel> addAddress({
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  });
  Future<AddressModel> updateAddress({
    required int id,
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  });
  Future<void> deleteAddress(int id);
}

class AddressRemoteDataSourceImpl implements AddressRemoteDataSource {
  final ApiClient apiClient;

  AddressRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<AddressModel>> getAddresses() async {
    try {
      final response = await apiClient.get(
        AppConstants.addressesEndpoint,
      );

      if (response.data['success'] == true) {
        final List<dynamic> data = response.data['data'];
        return data.map((json) => AddressModel.fromJson(json)).toList();
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get addresses',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AddressModel> addAddress({
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  }) async {
    try {
      final response = await apiClient.post(
        AppConstants.addressesEndpoint,
        data: {
          'fullName': fullName,
          'phone': phone,
          'city': city,
          'country': country,
          'street': street,
          'postalCode': postalCode,
        },
      );

      if (response.data['success'] == true) {
        return AddressModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to add address',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AddressModel> updateAddress({
    required int id,
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  }) async {
    try {
      final response = await apiClient.put(
        '${AppConstants.addressesEndpoint}/$id',
        data: {
          'fullName': fullName,
          'phone': phone,
          'city': city,
          'country': country,
          'street': street,
          'postalCode': postalCode,
        },
      );

      if (response.data['success'] == true) {
        return AddressModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to update address',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteAddress(int id) async {
    try {
      final response = await apiClient.delete(
        '${AppConstants.addressesEndpoint}/$id',
      );

      if (response.data['success'] != true) {
        throw ServerException(
          response.data['message'] ?? 'Failed to delete address',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
