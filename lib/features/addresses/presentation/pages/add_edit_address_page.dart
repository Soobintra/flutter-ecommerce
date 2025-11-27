import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../domain/entities/address.dart';
import '../bloc/addresses_bloc.dart';
import '../bloc/addresses_event.dart';
import '../bloc/addresses_state.dart';

class AddEditAddressPage extends StatelessWidget {
  final Address? address;

  const AddEditAddressPage({super.key, this.address});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddressesBloc>(),
      child: AddEditAddressView(address: address),
    );
  }
}

class AddEditAddressView extends StatefulWidget {
  final Address? address;

  const AddEditAddressView({super.key, this.address});

  @override
  State<AddEditAddressView> createState() => _AddEditAddressViewState();
}

class _AddEditAddressViewState extends State<AddEditAddressView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _streetController;
  late final TextEditingController _cityController;
  late final TextEditingController _countryController;
  late final TextEditingController _postalCodeController;

  bool get isEditing => widget.address != null;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.address?.fullName ?? '');
    _phoneController = TextEditingController(text: widget.address?.phone ?? '');
    _streetController = TextEditingController(text: widget.address?.street ?? '');
    _cityController = TextEditingController(text: widget.address?.city ?? '');
    _countryController = TextEditingController(text: widget.address?.country ?? '');
    _postalCodeController = TextEditingController(text: widget.address?.postalCode ?? '');
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      if (isEditing) {
        context.read<AddressesBloc>().add(
              UpdateAddressEvent(
                id: widget.address!.id,
                fullName: _fullNameController.text.trim(),
                phone: _phoneController.text.trim(),
                city: _cityController.text.trim(),
                country: _countryController.text.trim(),
                street: _streetController.text.trim(),
                postalCode: _postalCodeController.text.trim(),
              ),
            );
      } else {
        context.read<AddressesBloc>().add(
              AddAddressEvent(
                fullName: _fullNameController.text.trim(),
                phone: _phoneController.text.trim(),
                city: _cityController.text.trim(),
                country: _countryController.text.trim(),
                street: _streetController.text.trim(),
                postalCode: _postalCodeController.text.trim(),
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddressesBloc, AddressesState>(
      listener: (context, state) {
        if (state is AddressOperationSuccess) {
          Navigator.of(context).pop();
        } else if (state is AddressesError) {
          ErrorSnackBar.show(context, state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit Address' : 'Add Address'),
        ),
        body: BlocBuilder<AddressesBloc, AddressesState>(
          builder: (context, state) {
            final isLoading = state is AddressesLoading;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Full Name
                    TextFormField(
                      controller: _fullNameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        hintText: 'Enter full name',
                        prefixIcon: Icon(Icons.person_outlined),
                      ),
                      validator: (value) =>
                          Validators.validateRequired(value, 'Full name'),
                    ),
                    const SizedBox(height: 16),

                    // Phone
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone',
                        hintText: 'Enter phone number',
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                      validator: (value) =>
                          Validators.validatePhone(value, required: true),
                    ),
                    const SizedBox(height: 16),

                    // Street
                    TextFormField(
                      controller: _streetController,
                      decoration: const InputDecoration(
                        labelText: 'Street',
                        hintText: 'Enter street address',
                        prefixIcon: Icon(Icons.home_outlined),
                      ),
                      validator: (value) =>
                          Validators.validateRequired(value, 'Street'),
                    ),
                    const SizedBox(height: 16),

                    // City
                    TextFormField(
                      controller: _cityController,
                      decoration: const InputDecoration(
                        labelText: 'City',
                        hintText: 'Enter city',
                        prefixIcon: Icon(Icons.location_city_outlined),
                      ),
                      validator: (value) =>
                          Validators.validateRequired(value, 'City'),
                    ),
                    const SizedBox(height: 16),

                    // Country
                    TextFormField(
                      controller: _countryController,
                      decoration: const InputDecoration(
                        labelText: 'Country',
                        hintText: 'Enter country',
                        prefixIcon: Icon(Icons.public_outlined),
                      ),
                      validator: (value) =>
                          Validators.validateRequired(value, 'Country'),
                    ),
                    const SizedBox(height: 16),

                    // Postal Code
                    TextFormField(
                      controller: _postalCodeController,
                      decoration: const InputDecoration(
                        labelText: 'Postal Code',
                        hintText: 'Enter postal code',
                        prefixIcon: Icon(Icons.mail_outlined),
                      ),
                      validator: Validators.validatePostalCode,
                    ),
                    const SizedBox(height: 32),

                    // Save Button
                    ElevatedButton(
                      onPressed: isLoading ? null : _handleSave,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(isEditing ? 'Update Address' : 'Add Address'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
