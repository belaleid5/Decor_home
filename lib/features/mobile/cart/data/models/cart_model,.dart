import 'package:decor_app/features/mobile/cart/domain/entites/cart_entity.dart';

class CartModel extends CartEntity {
  CartModel({required int id, required int quantity})
    : super(productId: id, quantity: quantity);

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(id: json['product_id'], quantity: json['quantity']);
  }

  Map<String, dynamic> toJson() {
    return {'product_id': productId, 'quantity': quantity};
  }
}
