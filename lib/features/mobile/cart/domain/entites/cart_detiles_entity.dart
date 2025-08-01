import 'package:equatable/equatable.dart';

class CartDateliesEntity extends Equatable {
  final int id;
  final String name;
  final String image;
  final double price;
  final double salePrice;
  final bool isSale;
  final int quantity;
  final double totalPrice;

  const CartDateliesEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.salePrice,
    required this.isSale,
    required this.quantity,
    required this.totalPrice,
  });
  
  @override
  List<Object?> get props => [
    id,
    name,
    image,
    price,
    salePrice,
    isSale,
    quantity,
    totalPrice,
  ];
}
