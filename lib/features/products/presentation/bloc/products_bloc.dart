import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_product_detail.dart';
import '../../domain/usecases/get_products.dart';
import 'products_event.dart';
import 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProducts getProducts;
  final GetProductDetail getProductDetail;

  ProductsBloc({
    required this.getProducts,
    required this.getProductDetail,
  }) : super(const ProductsInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
    on<LoadMoreProductsEvent>(_onLoadMoreProducts);
    on<RefreshProductsEvent>(_onRefreshProducts);
    on<SearchProductsEvent>(_onSearchProducts);
    on<FilterProductsByCategoryEvent>(_onFilterByCategory);
    on<SortProductsEvent>(_onSortProducts);
    on<LoadProductDetailEvent>(_onLoadProductDetail);
  }

  Future<void> _onLoadProducts(
    LoadProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(const ProductsLoading());

    final result = await getProducts(
      GetProductsParams(
        query: event.query,
        categoryId: event.categoryId,
        page: event.page,
        sort: event.sort,
      ),
    );

    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (productPage) => emit(
        ProductsLoaded(
          products: productPage.products,
          currentPage: productPage.page,
          totalPages: productPage.totalPages,
          hasMore: !productPage.isLast,
          currentQuery: event.query,
          currentCategoryId: event.categoryId,
          currentSort: event.sort,
        ),
      ),
    );
  }

  Future<void> _onLoadMoreProducts(
    LoadMoreProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! ProductsLoaded || !currentState.hasMore) {
      return;
    }

    emit(ProductsLoadingMore(
      products: currentState.products,
      currentPage: currentState.currentPage,
    ));

    final result = await getProducts(
      GetProductsParams(
        query: currentState.currentQuery,
        categoryId: currentState.currentCategoryId,
        page: currentState.currentPage + 1,
        sort: currentState.currentSort,
      ),
    );

    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (productPage) => emit(
        ProductsLoaded(
          products: [...currentState.products, ...productPage.products],
          currentPage: productPage.page,
          totalPages: productPage.totalPages,
          hasMore: !productPage.isLast,
          currentQuery: currentState.currentQuery,
          currentCategoryId: currentState.currentCategoryId,
          currentSort: currentState.currentSort,
        ),
      ),
    );
  }

  Future<void> _onRefreshProducts(
    RefreshProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    final currentState = state;
    if (currentState is ProductsLoaded) {
      add(LoadProductsEvent(
        query: currentState.currentQuery,
        categoryId: currentState.currentCategoryId,
        page: 0,
        sort: currentState.currentSort,
      ));
    } else {
      add(const LoadProductsEvent());
    }
  }

Future<void> _onSearchProducts(
  SearchProductsEvent event,
  Emitter<ProductsState> emit,
) async {
  final currentState = state;
  final categoryId = currentState is ProductsLoaded ? currentState.currentCategoryId : null;
  final sort = currentState is ProductsLoaded ? currentState.currentSort : null;

  add(LoadProductsEvent(
    query: event.query.isEmpty ? null : event.query,
    categoryId: categoryId,
    page: 0,
    sort: sort,
  ));
}Future<void> _onFilterByCategory(
  FilterProductsByCategoryEvent event,
  Emitter<ProductsState> emit,
) async {
  final currentState = state;
  final query = currentState is ProductsLoaded ? currentState.currentQuery : null;
  final sort = currentState is ProductsLoaded ? currentState.currentSort : null;

  add(LoadProductsEvent(
    query: query,
    categoryId: event.categoryId,
    page: 0,
    sort: sort,
  ));
}  Future<void> _onSortProducts(
    SortProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    final currentState = state;
    if (currentState is ProductsLoaded) {
      add(LoadProductsEvent(
        query: currentState.currentQuery,
        categoryId: currentState.currentCategoryId,
        page: 0,
        sort: event.sort,
      ));
    }
  }

  Future<void> _onLoadProductDetail(
    LoadProductDetailEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(const ProductDetailLoading());

    final result = await getProductDetail(
      GetProductDetailParams(productId: event.productId),
    );

    result.fold(
      (failure) => emit(ProductDetailError(failure.message)),
      (product) => emit(ProductDetailLoaded(product)),
    );
  }
}
