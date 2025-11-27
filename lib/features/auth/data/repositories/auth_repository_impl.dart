import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/auth_models.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;
  final LocalStorage localStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
    required this.localStorage,
  });

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final request = LoginRequest(email: email, password: password);
      final tokenResponse = await remoteDataSource.login(request);

      // Save tokens
      await tokenStorage.saveTokens(
        accessToken: tokenResponse.accessToken,
        refreshToken: tokenResponse.refreshToken,
      );

      // Get and save user data
      final userModel = await remoteDataSource.getCurrentUser();
      await localStorage.saveUserData(userModel.toJson());

      return Right(userModel.toEntity());
    } on UnauthorizedException catch (e) {
      return Left(AuthFailure(e.message));
    } on ValidationException catch (e) {
      return Left(ValidationFailure(e.message, fieldErrors: e.fieldErrors));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      final userModel = await remoteDataSource.register(request);
      
      // Note: Registration doesn't auto-login according to API docs
      // User needs to login after registration
      
      return Right(userModel.toEntity());
    } on ValidationException catch (e) {
      return Left(ValidationFailure(e.message, fieldErrors: e.fieldErrors));
    } on ConflictException catch (e) {
      return Left(ConflictFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      // Call logout API
      await remoteDataSource.logout();

      // Clear local data
      await tokenStorage.clearTokens();
      await localStorage.clearUserData();

      return const Right(null);
    } on NetworkException catch (e) {
      // Even if API call fails, clear local data
      await tokenStorage.clearTokens();
      await localStorage.clearUserData();
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      // Even if API call fails, clear local data
      await tokenStorage.clearTokens();
      await localStorage.clearUserData();
      return Left(ServerFailure(e.message));
    } catch (e) {
      // Even if API call fails, clear local data
      await tokenStorage.clearTokens();
      await localStorage.clearUserData();
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final userModel = await remoteDataSource.getCurrentUser();
      await localStorage.saveUserData(userModel.toJson());
      return Right(userModel.toEntity());
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> updateProfile({
    String? name,
    String? email,
    String? phone,
    String? password,
    String? currentPassword,
  }) async {
    try {
      final request = UpdateProfileRequest(
        name: name,
        email: email,
        phone: phone,
        password: password,
        currentPassword: currentPassword,
      );
      final userModel = await remoteDataSource.updateProfile(request);
      await localStorage.saveUserData(userModel.toJson());
      return Right(userModel.toEntity());
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on ValidationException catch (e) {
      return Left(ValidationFailure(e.message, fieldErrors: e.fieldErrors));
    } on ConflictException catch (e) {
      return Left(ConflictFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    return await tokenStorage.hasTokens();
  }
}
