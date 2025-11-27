import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../../../cart/presentation/bloc/cart_state.dart';
import '../../../wishlist/presentation/bloc/wishlist_bloc.dart';
import '../../../wishlist/presentation/bloc/wishlist_event.dart';
import '../../../wishlist/presentation/bloc/wishlist_state.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_event.dart';
import '../bloc/products_state.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              sl<ProductsBloc>()..add(const LoadProductsEvent()),
        ),
        BlocProvider(create: (context) => sl<CartBloc>()),
        BlocProvider(
          create: (context) =>
              sl<WishlistBloc>()..add(const LoadWishlistEvent()),
        ),
      ],
      child: const ProductsView(),
    );
  }
}

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  bool _isGridView = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ProductsBloc>().add(const LoadMoreProductsEvent());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('Newest'),
            onTap: () {
              Navigator.pop(context);
              context.read<ProductsBloc>().add(
                const SortProductsEvent('newest'),
              );
            },
          ),
          ListTile(
            title: const Text('Price: Low to High'),
            onTap: () {
              Navigator.pop(context);
              context.read<ProductsBloc>().add(
                const SortProductsEvent('price_asc'),
              );
            },
          ),
          ListTile(
            title: const Text('Price: High to Low'),
            onTap: () {
              Navigator.pop(context);
              context.read<ProductsBloc>().add(
                const SortProductsEvent('price_desc'),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Search Products'),
        content: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Enter product name...',
            prefixIcon: Icon(Icons.search),
          ),
          autofocus: true,
          onSubmitted: (value) {
            Navigator.pop(dialogContext);
            context.read<ProductsBloc>().add(SearchProductsEvent(value));
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ProductsBloc>().add(
                SearchProductsEvent(_searchController.text),
              );
            },
            child: const Text('Search'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CartBloc, CartState>(
          listenWhen: (previous, current) {
            // Only listen when transitioning from loading to success/error
            if (previous is CartLoading &&
                (current is CartOperationSuccess || current is CartError)) {
              return true;
            }
            return false;
          },
          listener: (context, state) {
            ScaffoldMessenger.of(context).clearSnackBars();
            if (state is CartOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                  duration: const Duration(milliseconds: 1500),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            } else if (state is CartError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
        ),
        BlocListener<WishlistBloc, WishlistState>(
          listenWhen: (previous, current) {
            // Only listen when transitioning from loading to success/error
            if (previous is WishlistLoading &&
                (current is WishlistOperationSuccess ||
                    current is WishlistError)) {
              return true;
            }
            return false;
          },
          listener: (context, state) {
            ScaffoldMessenger.of(context).clearSnackBars();
            if (state is WishlistOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                  duration: const Duration(milliseconds: 1500),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            } else if (state is WishlistError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Products'),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: _showSearchDialog,
            ),
            IconButton(
              icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
              onPressed: () {
                setState(() {
                  _isGridView = !_isGridView;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.sort),
              onPressed: _showSortBottomSheet,
            ),
          ],
        ),
        body: BlocBuilder<ProductsBloc, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoading) {
              return const LoadingWidget();
            } else if (state is ProductsError) {
              return ErrorDisplayWidget(
                message: state.message,
                onRetry: () {
                  context.read<ProductsBloc>().add(
                    const RefreshProductsEvent(),
                  );
                },
              );
            } else if (state is ProductsLoaded) {
              if (state.products.isEmpty) {
                return const EmptyStateWidget(
                  icon: Icons.shopping_bag_outlined,
                  title: 'No products found',
                  message: 'Try adjusting your search or filters',
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<ProductsBloc>().add(
                    const RefreshProductsEvent(),
                  );
                },
                child: _isGridView
                    ? _buildGridView(state)
                    : _buildListView(state),
              );
            } else if (state is ProductsLoadingMore) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<ProductsBloc>().add(
                    const RefreshProductsEvent(),
                  );
                },
                child: _isGridView
                    ? _buildGridView(
                        ProductsLoaded(
                          products: state.products,
                          currentPage: state.currentPage,
                          totalPages: 0,
                          hasMore: true,
                        ),
                        showLoadingMore: true,
                      )
                    : _buildListView(
                        ProductsLoaded(
                          products: state.products,
                          currentPage: state.currentPage,
                          totalPages: 0,
                          hasMore: true,
                        ),
                        showLoadingMore: true,
                      ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildGridView(ProductsLoaded state, {bool showLoadingMore = false}) {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: state.products.length + (showLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return const Center(child: CircularProgressIndicator());
        }

        final product = state.products[index];
        return BlocBuilder<WishlistBloc, WishlistState>(
          builder: (context, wishlistState) {
            final wishlistProducts = wishlistState is WishlistLoaded
                ? wishlistState.products
                : wishlistState is WishlistOperationSuccess
                ? wishlistState.products
                : <dynamic>[];
            final isInWishlist = wishlistProducts.any(
              (p) => p.id == product.id,
            );

            return ProductCard(
              product: product,
              isInWishlist: isInWishlist,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(productId: product.id),
                  ),
                );
              },
              onAddToCart: () {
                context.read<CartBloc>().add(
                  AddToCartEvent(productId: product.id, quantity: 1),
                );
              },
              onToggleWishlist: () {
                if (isInWishlist) {
                  context.read<WishlistBloc>().add(
                    RemoveFromWishlistEvent(product.id),
                  );
                } else {
                  context.read<WishlistBloc>().add(
                    AddToWishlistEvent(product.id),
                  );
                }
              },
            );
          },
        );
      },
    );
  }

  Widget _buildListView(ProductsLoaded state, {bool showLoadingMore = false}) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(8),
      itemCount: state.products.length + (showLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final product = state.products[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.all(8),
            leading: product.imageUrl != null
                ? Image.network(
                    '${sl<String>()}${product.imageUrl}',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[200],
                      child: const Icon(Icons.image_not_supported),
                    ),
                  )
                : Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[200],
                    child: const Icon(Icons.shopping_bag),
                  ),
            title: Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (product.categoryName != null) Text(product.categoryName!),
                const SizedBox(height: 4),
                if (product.rating != null)
                  Row(
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.amber[700]),
                      const SizedBox(width: 4),
                      Text(product.displayRating),
                    ],
                  ),
              ],
            ),
            trailing: Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(productId: product.id),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
