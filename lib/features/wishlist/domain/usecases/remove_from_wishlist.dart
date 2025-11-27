import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/wishlist_repository.dart';

class RemoveFromWishlist implements UseCase<void, RemoveFromWishlistParams> {
  final WishlistRepository repository;

  RemoveFromWishlist(this.repository);

  @override
  Future<Either<Failure, void>> call(RemoveFromWishlistParams params) async {
    return await repository.removeFromWishlist(params.productId);
  }
}

class RemoveFromWishlistParams extends Equatable {
  final int productId;

  const RemoveFromWishlistParams({required this.productId});

  @override
  List<Object?> get props => [productId];
}
