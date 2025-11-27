import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/address.dart';

part 'address_model.freezed.dart';
part 'address_model.g.dart';

@freezed
class AddressModel with _$AddressModel {
  const AddressModel._();

  const factory AddressModel({
    required int id,
    required String fullName,
    required String phone,
    required String city,
    required String country,
    required String street,
    required String postalCode,
  }) = _AddressModel;

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  Address toEntity() {
    return Address(
      id: id,
      fullName: fullName,
      phone: phone,
      city: city,
      country: country,
      street: street,
      postalCode: postalCode,
    );
  }

  factory AddressModel.fromEntity(Address address) {
    return AddressModel(
      id: address.id,
      fullName: address.fullName,
      phone: address.phone,
      city: address.city,
      country: address.country,
      street: address.street,
      postalCode: address.postalCode,
    );
  }
}
