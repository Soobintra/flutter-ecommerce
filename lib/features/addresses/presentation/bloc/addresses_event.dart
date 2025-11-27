import 'package:equatable/equatable.dart';

abstract class AddressesEvent extends Equatable {
  const AddressesEvent();

  @override
  List<Object?> get props => [];
}

class LoadAddressesEvent extends AddressesEvent {
  const LoadAddressesEvent();
}

class RefreshAddressesEvent extends AddressesEvent {
  const RefreshAddressesEvent();
}

class AddAddressEvent extends AddressesEvent {
  final String fullName;
  final String phone;
  final String city;
  final String country;
  final String street;
  final String postalCode;

  const AddAddressEvent({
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

class UpdateAddressEvent extends AddressesEvent {
  final int id;
  final String fullName;
  final String phone;
  final String city;
  final String country;
  final String street;
  final String postalCode;

  const UpdateAddressEvent({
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

class DeleteAddressEvent extends AddressesEvent {
  final int id;

  const DeleteAddressEvent(this.id);

  @override
  List<Object?> get props => [id];
}
