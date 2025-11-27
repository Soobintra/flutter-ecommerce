import 'package:equatable/equatable.dart';

abstract class WishlistEvent extends Equatable {
  const WishlistEvent();

  @override
  List<Object?> get props => [];
}

class LoadWishlistEvent extends WishlistEvent {
  const LoadWishlistEvent();
}

class RefreshWishlistEvent extends WishlistEvent {
  const RefreshWishlistEvent();
}

class AddToWishlistEvent extends WishlistEvent {
  final int productId;

  const AddToWishlistEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class RemoveFromWishlistEvent extends WishlistEvent {
  final int productId;

  const RemoveFromWishlistEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}
