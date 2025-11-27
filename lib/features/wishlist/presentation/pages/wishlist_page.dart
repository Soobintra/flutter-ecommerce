import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../products/presentation/widgets/product_card.dart';
import '../../../products/presentation/pages/product_detail_page.dart';
import '../bloc/wishlist_bloc.dart';
import '../bloc/wishlist_event.dart';
import '../bloc/wishlist_state.dart';

class WishlistPage extends StatelessWidget {
  final VoidCallback? onNavigateToProducts;

  const WishlistPage({super.key, this.onNavigateToProducts});

  @override
  Widget build(BuildContext context) {
    return WishlistView(onNavigateToProducts: onNavigateToProducts);
  }
}

class WishlistView extends StatelessWidget {
  final VoidCallback? onNavigateToProducts;

  const WishlistView({super.key, this.onNavigateToProducts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: BlocConsumer<WishlistBloc, WishlistState>(
        listener: (context, state) {
          if (state is WishlistOperationSuccess) {
            SuccessSnackBar.show(context, state.message);
          } else if (state is WishlistError) {
            ErrorSnackBar.show(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is WishlistLoading) {
            return const LoadingWidget();
          } else if (state is WishlistError) {
            return ErrorDisplayWidget(
              message: state.message,
              onRetry: () {
                context.read<WishlistBloc>().add(const LoadWishlistEvent());
              },
            );
          } else if (state is WishlistLoaded ||
              state is WishlistOperationSuccess) {
            final products = state is WishlistLoaded
                ? state.products
                : (state as WishlistOperationSuccess).products;

            if (products.isEmpty) {
              return EmptyWishlistWidget(onBrowse: onNavigateToProducts);
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<WishlistBloc>().add(const RefreshWishlistEvent());
              },
              child: GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    isInWishlist: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailPage(productId: product.id),
                        ),
                      );
                    },
                    onAddToCart: () {
                      // TODO: Implement add to cart
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.title} added to cart'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    onToggleWishlist: () {
                      context.read<WishlistBloc>().add(
                        RemoveFromWishlistEvent(product.id),
                      );
                    },
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
