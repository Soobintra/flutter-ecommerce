import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final int id;
  final String fullName;
  final String phone;
  final String city;
  final String country;
  final String street;
  final String postalCode;

  const Address({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.country,
    required this.street,
    required this.postalCode,
  });

  String get fullAddress => '$street, $city, $country $postalCode';

  @override
  List<Object?> get props => [
        id,
        fullName,
        phone,
        city,
        country,
        street,
        postalCode,
      ];
}
