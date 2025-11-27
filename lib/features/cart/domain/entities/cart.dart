import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final int productId;
  final String title;
  final double price;
  final int quantity;
  final double subtotal;
  final String? imageUrl;

  const CartItem({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.subtotal,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [
    productId,
    title,
    price,
    quantity,
    subtotal,
    imageUrl,
  ];
}

class Cart extends Equatable {
  final List<CartItem> items;
  final double total;

  const Cart({required this.items, required this.total});

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => items.isEmpty;

  bool get isNotEmpty => items.isNotEmpty;

  @override
  List<Object?> get props => [items, total];
}
