import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductDetail implements UseCase<Product, GetProductDetailParams> {
  final ProductRepository repository;

  GetProductDetail(this.repository);

  @override
  Future<Either<Failure, Product>> call(GetProductDetailParams params) async {
    return await repository.getProductById(params.productId);
  }
}

class GetProductDetailParams extends Equatable {
  final int productId;

  const GetProductDetailParams({required this.productId});

  @override
  List<Object?> get props => [productId];
}
