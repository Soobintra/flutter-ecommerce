import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/address_repository.dart';

class DeleteAddress implements UseCase<void, DeleteAddressParams> {
  final AddressRepository repository;

  DeleteAddress(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteAddressParams params) async {
    return await repository.deleteAddress(params.id);
  }
}

class DeleteAddressParams extends Equatable {
  final int id;

  const DeleteAddressParams({required this.id});

  @override
  List<Object?> get props => [id];
}
