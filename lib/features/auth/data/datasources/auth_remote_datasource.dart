import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/auth_models.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<TokenResponse> login(LoginRequest request);
  Future<UserModel> register(RegisterRequest request);
  Future<void> logout();
  Future<TokenResponse> refreshToken(String refreshToken);
  Future<UserModel> getCurrentUser();
  Future<UserModel> updateProfile(UpdateProfileRequest request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<TokenResponse> login(LoginRequest request) async {
    try {
      final response = await apiClient.post(
        '${AppConstants.authEndpoint}/login',
        data: request.toJson(),
      );

      if (response.data['success'] == true) {
        return TokenResponse.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Login failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel> register(RegisterRequest request) async {
    try {
      final response = await apiClient.post(
        '${AppConstants.authEndpoint}/register',
        data: request.toJson(),
      );

      if (response.data['success'] == true) {
        return UserModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Registration failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      final response = await apiClient.post(
        '${AppConstants.authEndpoint}/logout',
      );

      if (response.data['success'] != true) {
        throw ServerException(
          response.data['message'] ?? 'Logout failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TokenResponse> refreshToken(String refreshToken) async {
    try {
      final response = await apiClient.post(
        '${AppConstants.authEndpoint}/refresh',
        data: {'refreshToken': refreshToken},
      );

      if (response.data['success'] == true) {
        return TokenResponse.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Token refresh failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await apiClient.get('${AppConstants.authEndpoint}/me');

      if (response.data['success'] == true) {
        return UserModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to get user',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel> updateProfile(UpdateProfileRequest request) async {
    try {
      final response = await apiClient.put(
        '${AppConstants.usersEndpoint}/me',
        data: request.toJson(),
      );

      if (response.data['success'] == true) {
        return UserModel.fromJson(response.data['data']);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to update profile',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
