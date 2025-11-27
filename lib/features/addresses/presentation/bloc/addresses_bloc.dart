import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/address.dart';
import '../../domain/usecases/add_address.dart';
import '../../domain/usecases/delete_address.dart';
import '../../domain/usecases/get_addresses.dart';
import '../../domain/usecases/update_address.dart';
import 'addresses_event.dart';
import 'addresses_state.dart';

class AddressesBloc extends Bloc<AddressesEvent, AddressesState> {
  final GetAddresses getAddresses;
  final AddAddress addAddress;
  final UpdateAddress updateAddress;
  final DeleteAddress deleteAddress;

  AddressesBloc({
    required this.getAddresses,
    required this.addAddress,
    required this.updateAddress,
    required this.deleteAddress,
  }) : super(const AddressesInitial()) {
    on<LoadAddressesEvent>(_onLoadAddresses);
    on<RefreshAddressesEvent>(_onRefreshAddresses);
    on<AddAddressEvent>(_onAddAddress);
    on<UpdateAddressEvent>(_onUpdateAddress);
    on<DeleteAddressEvent>(_onDeleteAddress);
  }

  Future<void> _onLoadAddresses(
    LoadAddressesEvent event,
    Emitter<AddressesState> emit,
  ) async {
    emit(const AddressesLoading());

    final result = await getAddresses(NoParams());

    result.fold(
      (failure) => emit(AddressesError(failure.message)),
      (addresses) => emit(AddressesLoaded(addresses)),
    );
  }

  Future<void> _onRefreshAddresses(
    RefreshAddressesEvent event,
    Emitter<AddressesState> emit,
  ) async {
    final result = await getAddresses(NoParams());

    result.fold(
      (failure) => emit(AddressesError(failure.message)),
      (addresses) => emit(AddressesLoaded(addresses)),
    );
  }

  Future<void> _onAddAddress(
    AddAddressEvent event,
    Emitter<AddressesState> emit,
  ) async {
    // Get current addresses from state
    final currentAddresses = state is AddressesLoaded
        ? (state as AddressesLoaded).addresses
        : state is AddressOperationSuccess
            ? (state as AddressOperationSuccess).addresses
            : <Address>[];

    final result = await addAddress(
      AddAddressParams(
        fullName: event.fullName,
        phone: event.phone,
        city: event.city,
        country: event.country,
        street: event.street,
        postalCode: event.postalCode,
      ),
    );

    result.fold(
      (failure) => emit(AddressesError(failure.message)),
      (address) {
        // Optimistically update local state by adding new address
        final updatedAddresses = [...currentAddresses, address];
        emit(
          AddressOperationSuccess(updatedAddresses, 'Address added successfully'),
        );
      },
    );
  }

  Future<void> _onUpdateAddress(
    UpdateAddressEvent event,
    Emitter<AddressesState> emit,
  ) async {
    // Get current addresses from state
    final currentAddresses = state is AddressesLoaded
        ? (state as AddressesLoaded).addresses
        : state is AddressOperationSuccess
            ? (state as AddressOperationSuccess).addresses
            : <Address>[];

    final result = await updateAddress(
      UpdateAddressParams(
        id: event.id,
        fullName: event.fullName,
        phone: event.phone,
        city: event.city,
        country: event.country,
        street: event.street,
        postalCode: event.postalCode,
      ),
    );

    result.fold(
      (failure) => emit(AddressesError(failure.message)),
      (address) {
        // Optimistically update local state by replacing the updated address
        final updatedAddresses = currentAddresses.map((a) => a.id == address.id ? address : a).toList();
        emit(
          AddressOperationSuccess(updatedAddresses, 'Address updated successfully'),
        );
      },
    );
  }

  Future<void> _onDeleteAddress(
    DeleteAddressEvent event,
    Emitter<AddressesState> emit,
  ) async {
    // Get current addresses from state
    final currentAddresses = state is AddressesLoaded
        ? (state as AddressesLoaded).addresses
        : state is AddressOperationSuccess
            ? (state as AddressOperationSuccess).addresses
            : <Address>[];

    final result = await deleteAddress(
      DeleteAddressParams(id: event.id),
    );

    result.fold(
      (failure) => emit(AddressesError(failure.message)),
      (_) {
        // Optimistically update local state by removing the deleted address
        final updatedAddresses = currentAddresses.where((a) => a.id != event.id).toList();
        emit(
          AddressOperationSuccess(updatedAddresses, 'Address deleted successfully'),
        );
      },
    );
  }
}
