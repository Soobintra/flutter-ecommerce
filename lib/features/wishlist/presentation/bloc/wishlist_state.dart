import 'package:equatable/equatable.dart';
import '../../../products/domain/entities/product.dart';

abstract class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object?> get props => [];
}

class WishlistInitial extends WishlistState {
  const WishlistInitial();
}

class WishlistLoading extends WishlistState {
  const WishlistLoading();
}

class WishlistLoaded extends WishlistState {
  final List<Product> products;

  const WishlistLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

class WishlistOperationSuccess extends WishlistState {
  final String message;
  final List<Product> products;

  const WishlistOperationSuccess({
    required this.message,
    required this.products,
  });

  @override
  List<Object?> get props => [message, products];
}

class WishlistError extends WishlistState {
  final String message;

  const WishlistError(this.message);

  @override
  List<Object?> get props => [message];
}
