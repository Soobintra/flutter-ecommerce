import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../products/domain/entities/product.dart';

abstract class WishlistRepository {
  Future<Either<Failure, List<Product>>> getWishlist();
  Future<Either<Failure, void>> addToWishlist(int productId);
  Future<Either<Failure, void>> removeFromWishlist(int productId);
}
