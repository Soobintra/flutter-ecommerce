import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/address.dart';
import '../repositories/address_repository.dart';

class UpdateAddress implements UseCase<Address, UpdateAddressParams> {
  final AddressRepository repository;

  UpdateAddress(this.repository);

  @override
  Future<Either<Failure, Address>> call(UpdateAddressParams params) async {
    return await repository.updateAddress(
      id: params.id,
      fullName: params.fullName,
      phone: params.phone,
      city: params.city,
      country: params.country,
      street: params.street,
      postalCode: params.postalCode,
    );
  }
}

class UpdateAddressParams extends Equatable {
  final int id;
  final String fullName;
  final String phone;
  final String city;
  final String country;
  final String street;
  final String postalCode;

  const UpdateAddressParams({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.country,
    required this.street,
    required this.postalCode,
  });

  @override
  List<Object?> get props => [id, fullName, phone, city, country, street, postalCode];
}
