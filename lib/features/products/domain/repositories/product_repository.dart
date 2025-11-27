import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/product.dart';

class ProductPage {
  final List<Product> products;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool isLast;

  const ProductPage({
    required this.products,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.isLast,
  });
}

abstract class ProductRepository {
  Future<Either<Failure, ProductPage>> getProducts({
    String? query,
    int? categoryId,
    int page = 0,
    int size = 10,
    String? sort,
  });
  
  Future<Either<Failure, Product>> getProductById(int id);
}
