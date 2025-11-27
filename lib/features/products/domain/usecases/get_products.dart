import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/product_repository.dart';

class GetProducts implements UseCase<ProductPage, GetProductsParams> {
  final ProductRepository repository;

  GetProducts(this.repository);

  @override
  Future<Either<Failure, ProductPage>> call(GetProductsParams params) async {
    return await repository.getProducts(
      query: params.query,
      categoryId: params.categoryId,
      page: params.page,
      size: params.size,
      sort: params.sort,
    );
  }
}

class GetProductsParams extends Equatable {
  final String? query;
  final int? categoryId;
  final int page;
  final int size;
  final String? sort;

  const GetProductsParams({
    this.query,
    this.categoryId,
    this.page = 0,
    this.size = 10,
    this.sort,
  });

  @override
  List<Object?> get props => [query, categoryId, page, size, sort];
}
