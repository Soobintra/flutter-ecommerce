import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String title;
  final String? description;
  final double price;
  final String? imageUrl;
  final int stock;
  final int? categoryId;
  final String? categoryName;
  final double? rating;
  final DateTime createdAt;

  const Product({
    required this.id,
    required this.title,
    this.description,
    required this.price,
    this.imageUrl,
    required this.stock,
    this.categoryId,
    this.categoryName,
    this.rating,
    required this.createdAt,
  });

  bool get isInStock => stock > 0;
  bool get hasDiscount => false; // Can be extended later
  
  String get displayRating {
    if (rating == null) return 'N/A';
    return rating!.toStringAsFixed(1);
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        imageUrl,
        stock,
        categoryId,
        categoryName,
        rating,
        createdAt,
      ];
}
