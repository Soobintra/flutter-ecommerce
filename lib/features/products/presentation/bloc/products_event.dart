import 'package:equatable/equatable.dart';

abstract class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

class LoadProductsEvent extends ProductsEvent {
  final String? query;
  final int? categoryId;
  final int page;
  final String? sort;

  const LoadProductsEvent({
    this.query,
    this.categoryId,
    this.page = 0,
    this.sort,
  });

  @override
  List<Object?> get props => [query, categoryId, page, sort];
}

class LoadMoreProductsEvent extends ProductsEvent {
  const LoadMoreProductsEvent();
}

class RefreshProductsEvent extends ProductsEvent {
  const RefreshProductsEvent();
}

class SearchProductsEvent extends ProductsEvent {
  final String query;

  const SearchProductsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterProductsByCategoryEvent extends ProductsEvent {
  final int? categoryId;

  const FilterProductsByCategoryEvent(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class SortProductsEvent extends ProductsEvent {
  final String sort;

  const SortProductsEvent(this.sort);

  @override
  List<Object?> get props => [sort];
}

class LoadProductDetailEvent extends ProductsEvent {
  final int productId;

  const LoadProductDetailEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}
