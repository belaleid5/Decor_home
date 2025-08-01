import 'package:equatable/equatable.dart';

class CartEntity extends Equatable {
  final int productId;
  final int quantity;

  CartEntity({required this.productId, required this.quantity});

  List<Object?> get props => [productId, quantity];
}
