import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/cart.dart';

part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@freezed
class CartItemModel with _$CartItemModel {
  const CartItemModel._();

  const factory CartItemModel({
    required int productId,
    required String title,
    required double price,
    required int quantity,
    required double subtotal,
    String? imageUrl,
  }) = _CartItemModel;

  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);

  CartItem toEntity() {
    return CartItem(
      productId: productId,
      title: title,
      price: price,
      quantity: quantity,
      subtotal: subtotal,
      imageUrl: imageUrl,
    );
  }

  factory CartItemModel.fromEntity(CartItem item) {
    return CartItemModel(
      productId: item.productId,
      title: item.title,
      price: item.price,
      quantity: item.quantity,
      subtotal: item.subtotal,
      imageUrl: item.imageUrl,
    );
  }
}

@freezed
class CartModel with _$CartModel {
  const CartModel._();

  const factory CartModel({
    required List<CartItemModel> items,
    required double total,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  Cart toEntity() {
    return Cart(
      items: items.map((item) => item.toEntity()).toList(),
      total: total,
    );
  }

  factory CartModel.fromEntity(Cart cart) {
    return CartModel(
      items: cart.items.map((item) => CartItemModel.fromEntity(item)).toList(),
      total: cart.total,
    );
  }
}
