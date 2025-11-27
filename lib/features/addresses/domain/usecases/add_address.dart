import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/address.dart';
import '../repositories/address_repository.dart';

class AddAddress implements UseCase<Address, AddAddressParams> {
  final AddressRepository repository;

  AddAddress(this.repository);

  @override
  Future<Either<Failure, Address>> call(AddAddressParams params) async {
    return await repository.addAddress(
      fullName: params.fullName,
      phone: params.phone,
      city: params.city,
      country: params.country,
      street: params.street,
      postalCode: params.postalCode,
    );
  }
}

class AddAddressParams extends Equatable {
  final String fullName;
  final String phone;
  final String city;
  final String country;
  final String street;
  final String postalCode;

  const AddAddressParams({
    required this.fullName,
    required this.phone,
    required this.city,
    required this.country,
    required this.street,
    required this.postalCode,
  });

  @override
  List<Object?> get props => [fullName, phone, city, country, street, postalCode];
}
