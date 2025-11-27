import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/wishlist_repository.dart';

class AddToWishlist implements UseCase<void, AddToWishlistParams> {
  final WishlistRepository repository;

  AddToWishlist(this.repository);

  @override
  Future<Either<Failure, void>> call(AddToWishlistParams params) async {
    return await repository.addToWishlist(params.productId);
  }
}

class AddToWishlistParams extends Equatable {
  final int productId;

  const AddToWishlistParams({required this.productId});

  @override
  List<Object?> get props => [productId];
}
