import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/add_to_wishlist.dart';
import '../../domain/usecases/get_wishlist.dart';
import '../../domain/usecases/remove_from_wishlist.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final GetWishlist getWishlist;
  final AddToWishlist addToWishlist;
  final RemoveFromWishlist removeFromWishlist;

  WishlistBloc({
    required this.getWishlist,
    required this.addToWishlist,
    required this.removeFromWishlist,
  }) : super(const WishlistInitial()) {
    on<LoadWishlistEvent>(_onLoadWishlist);
    on<RefreshWishlistEvent>(_onRefreshWishlist);
    on<AddToWishlistEvent>(_onAddToWishlist);
    on<RemoveFromWishlistEvent>(_onRemoveFromWishlist);
  }

  Future<void> _onLoadWishlist(
    LoadWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    emit(const WishlistLoading());

    final result = await getWishlist(NoParams());

    result.fold(
      (failure) => emit(WishlistError(failure.message)),
      (products) => emit(WishlistLoaded(products)),
    );
  }

  Future<void> _onRefreshWishlist(
    RefreshWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    final result = await getWishlist(NoParams());

    result.fold(
      (failure) => emit(WishlistError(failure.message)),
      (products) => emit(WishlistLoaded(products)),
    );
  }

  Future<void> _onAddToWishlist(
    AddToWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    final result = await addToWishlist(
      AddToWishlistParams(productId: event.productId),
    );

    await result.fold(
      (failure) async => emit(WishlistError(failure.message)),
      (_) async {
        // Reload wishlist after adding
        final wishlistResult = await getWishlist(NoParams());
        wishlistResult.fold(
          (failure) => emit(WishlistError(failure.message)),
          (products) => emit(WishlistOperationSuccess(
            message: 'Added to wishlist',
            products: products,
          )),
        );
      },
    );
  }

  Future<void> _onRemoveFromWishlist(
    RemoveFromWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    final result = await removeFromWishlist(
      RemoveFromWishlistParams(productId: event.productId),
    );

    await result.fold(
      (failure) async => emit(WishlistError(failure.message)),
      (_) async {
        // Reload wishlist after removing
        final wishlistResult = await getWishlist(NoParams());
        wishlistResult.fold(
          (failure) => emit(WishlistError(failure.message)),
          (products) => emit(WishlistOperationSuccess(
            message: 'Removed from wishlist',
            products: products,
          )),
        );
      },
    );
  }
}
