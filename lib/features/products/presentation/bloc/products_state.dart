import 'package:equatable/equatable.dart';
import '../../domain/entities/product.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

class ProductsLoaded extends ProductsState {
  final List<Product> products;
  final int currentPage;
  final int totalPages;
  final bool hasMore;
  final String? currentQuery;
  final int? currentCategoryId;
  final String? currentSort;

  const ProductsLoaded({
    required this.products,
    required this.currentPage,
    required this.totalPages,
    required this.hasMore,
    this.currentQuery,
    this.currentCategoryId,
    this.currentSort,
  });

  @override
  List<Object?> get props => [
        products,
        currentPage,
        totalPages,
        hasMore,
        currentQuery,
        currentCategoryId,
        currentSort,
      ];

  ProductsLoaded copyWith({
    List<Product>? products,
    int? currentPage,
    int? totalPages,
    bool? hasMore,
    String? currentQuery,
    int? currentCategoryId,
    String? currentSort,
  }) {
    return ProductsLoaded(
      products: products ?? this.products,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      hasMore: hasMore ?? this.hasMore,
      currentQuery: currentQuery ?? this.currentQuery,
      currentCategoryId: currentCategoryId ?? this.currentCategoryId,
      currentSort: currentSort ?? this.currentSort,
    );
  }
}

class ProductsLoadingMore extends ProductsState {
  final List<Product> products;
  final int currentPage;

  const ProductsLoadingMore({
    required this.products,
    required this.currentPage,
  });

  @override
  List<Object?> get props => [products, currentPage];
}

class ProductsError extends ProductsState {
  final String message;

  const ProductsError(this.message);

  @override
  List<Object?> get props => [message];
}

class ProductDetailLoading extends ProductsState {
  const ProductDetailLoading();
}

class ProductDetailLoaded extends ProductsState {
  final Product product;

  const ProductDetailLoaded(this.product);

  @override
  List<Object?> get props => [product];
}

class ProductDetailError extends ProductsState {
  final String message;

  const ProductDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
