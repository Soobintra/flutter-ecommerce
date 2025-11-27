import 'package:equatable/equatable.dart';
import '../../domain/entities/address.dart';

abstract class AddressesState extends Equatable {
  const AddressesState();

  @override
  List<Object?> get props => [];
}

class AddressesInitial extends AddressesState {
  const AddressesInitial();
}

class AddressesLoading extends AddressesState {
  const AddressesLoading();
}

class AddressesLoaded extends AddressesState {
  final List<Address> addresses;

  const AddressesLoaded(this.addresses);

  @override
  List<Object?> get props => [addresses];
}

class AddressesError extends AddressesState {
  final String message;

  const AddressesError(this.message);

  @override
  List<Object?> get props => [message];
}

class AddressOperationSuccess extends AddressesState {
  final List<Address> addresses;
  final String message;

  const AddressOperationSuccess(this.addresses, this.message);

  @override
  List<Object?> get props => [addresses, message];
}
