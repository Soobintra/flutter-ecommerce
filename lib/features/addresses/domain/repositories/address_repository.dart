import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/address.dart';

abstract class AddressRepository {
  Future<Either<Failure, List<Address>>> getAddresses();
  Future<Either<Failure, Address>> addAddress({
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  });
  Future<Either<Failure, Address>> updateAddress({
    required int id,
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  });
  Future<Either<Failure, void>> deleteAddress(int id);
}
