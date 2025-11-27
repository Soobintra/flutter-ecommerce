import 'package:equatable/equatable.dart';

class OrderItem extends Equatable {
  final int productId;
  final String title;
  final double price;
  final int quantity;
  final double subtotal;

  const OrderItem({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.subtotal,
  });

  @override
  List<Object?> get props => [productId, title, price, quantity, subtotal];
}

class Order extends Equatable {
  final int id;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final List<OrderItem> items;

  const Order({
    required this.id,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.items,
  });

  String get statusDisplay {
    switch (status.toUpperCase()) {
      case 'NEW':
        return 'Pending';
      case 'PAID':
        return 'Paid';
      case 'SHIPPED':
        return 'Shipped';
      case 'DELIVERED':
        return 'Delivered';
      case 'CANCELLED':
        return 'Cancelled';
      default:
        return status;
    }
  }

  bool get isPending => status.toUpperCase() == 'NEW';
  bool get isPaid => status.toUpperCase() == 'PAID';
  bool get isShipped => status.toUpperCase() == 'SHIPPED';
  bool get isDelivered => status.toUpperCase() == 'DELIVERED';
  bool get isCancelled => status.toUpperCase() == 'CANCELLED';

  @override
  List<Object?> get props => [id, totalAmount, status, createdAt, items];
}
