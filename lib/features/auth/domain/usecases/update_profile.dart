import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class UpdateProfile implements UseCase<User, UpdateProfileParams> {
  final AuthRepository repository;

  UpdateProfile(this.repository);

  @override
  Future<Either<Failure, User>> call(UpdateProfileParams params) async {
    return await repository.updateProfile(
      name: params.name,
      email: params.email,
      phone: params.phone,
      password: params.password,
      currentPassword: params.currentPassword,
    );
  }
}

class UpdateProfileParams extends Equatable {
  final String? name;
  final String? email;
  final String? phone;
  final String? password;
  final String? currentPassword;

  const UpdateProfileParams({
    this.name,
    this.email,
    this.phone,
    this.password,
    this.currentPassword,
  });

  @override
  List<Object?> get props => [name, email, phone, password, currentPassword];
}
