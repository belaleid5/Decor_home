import 'package:equatable/equatable.dart';

class ProductDetailsEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final List<String> images;
  final bool inStock;
  final double rating;
  final int reviewCount;
  final List<String> features;

  const ProductDetailsEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.images,
    required this.inStock,
    required this.rating,
    required this.reviewCount,
    required this.features,
  });

  @override
  List<Object> get props => [
    id,
    name,
    description,
    price,
    category,
    images,
    inStock,
    rating,
    reviewCount,
    features,
  ];
}