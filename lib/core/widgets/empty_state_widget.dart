import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.grey[700],
                  ),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onActionPressed != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onActionPressed,
                icon: const Icon(Icons.add),
                label: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class EmptyCartWidget extends StatelessWidget {
  final VoidCallback? onShopNow;

  const EmptyCartWidget({super.key, this.onShopNow});

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: Icons.shopping_cart_outlined,
      title: 'Your cart is empty',
      message: 'Add items to your cart to get started',
      actionLabel: onShopNow != null ? 'Shop Now' : null,
      onActionPressed: onShopNow,
    );
  }
}

class EmptyWishlistWidget extends StatelessWidget {
  final VoidCallback? onBrowse;

  const EmptyWishlistWidget({super.key, this.onBrowse});

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: Icons.favorite_border,
      title: 'Your wishlist is empty',
      message: 'Save items you love to your wishlist',
      actionLabel: onBrowse != null ? 'Browse Products' : null,
      onActionPressed: onBrowse,
    );
  }
}

class EmptyOrdersWidget extends StatelessWidget {
  final VoidCallback? onShopNow;

  const EmptyOrdersWidget({super.key, this.onShopNow});

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: Icons.shopping_bag_outlined,
      title: 'No orders yet',
      message: 'Start shopping to see your orders here',
      actionLabel: onShopNow != null ? 'Start Shopping' : null,
      onActionPressed: onShopNow,
    );
  }
}

class EmptyAddressesWidget extends StatelessWidget {
  final VoidCallback? onAdd;

  const EmptyAddressesWidget({super.key, this.onAdd});

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: Icons.location_on_outlined,
      title: 'No addresses saved',
      message: 'Add a delivery address to place orders',
      actionLabel: onAdd != null ? 'Add Address' : null,
      onActionPressed: onAdd,
    );
  }
}

class NoSearchResultsWidget extends StatelessWidget {
  final String query;

  const NoSearchResultsWidget({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: Icons.search_off,
      title: 'No results found',
      message: 'Try adjusting your search for "$query"',
    );
  }
}
