import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../bloc/addresses_bloc.dart';
import '../bloc/addresses_event.dart';
import '../bloc/addresses_state.dart';
import 'add_edit_address_page.dart';

class AddressesPage extends StatelessWidget {
  const AddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddressesBloc>()..add(const LoadAddressesEvent()),
      child: const AddressesView(),
    );
  }
}

class AddressesView extends StatelessWidget {
  const AddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Addresses'),
      ),
      body: BlocConsumer<AddressesBloc, AddressesState>(
        listener: (context, state) {
          if (state is AddressOperationSuccess) {
            SuccessSnackBar.show(context, state.message);
          } else if (state is AddressesError) {
            ErrorSnackBar.show(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is AddressesLoading) {
            return const LoadingWidget();
          } else if (state is AddressesError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () {
                context.read<AddressesBloc>().add(const LoadAddressesEvent());
              },
            );
          } else if (state is AddressesLoaded || state is AddressOperationSuccess) {
            final addresses = state is AddressesLoaded
                ? state.addresses
                : (state as AddressOperationSuccess).addresses;

            if (addresses.isEmpty) {
              return EmptyAddressesWidget(
                onAdd: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AddEditAddressPage(),
                    ),
                  );
                },
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<AddressesBloc>().add(const RefreshAddressesEvent());
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: addresses.length,
                itemBuilder: (context, index) {
                  final address = addresses[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).primaryColor,
                        child: const Icon(
                          Icons.location_on,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        address.fullName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Text(address.fullAddress),
                          const SizedBox(height: 4),
                          Text(
                            address.phone,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'edit') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddEditAddressPage(
                                  address: address,
                                ),
                              ),
                            );
                          } else if (value == 'delete') {
                            _showDeleteDialog(context, address.id, address.fullName);
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'edit',
                            child: Row(
                              children: [
                                Icon(Icons.edit),
                                SizedBox(width: 8),
                                Text('Edit'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red),
                                SizedBox(width: 8),
                                Text('Delete', style: TextStyle(color: Colors.red)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditAddressPage(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int id, String fullName) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Address'),
        content: Text('Are you sure you want to delete the address for "$fullName"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AddressesBloc>().add(DeleteAddressEvent(id));
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
