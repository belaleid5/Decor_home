import 'package:decor_app/features/mobile/cart/domain/entites/cart_detiles_entity.dart';

class CartItemModel extends CartDateliesEntity {
  const CartItemModel({
    required super.id,
    required super.name,
    required super.image,
    required super.price,
    required super.salePrice,
    required super.isSale,
    required super.quantity,
    required super.totalPrice,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json["items"]['id'],
      name: json["items"]['name'],
      image: json["items"]['image'],
      price: (json["items"]['price'] as num).toDouble(),
      salePrice: (json["items"]['sale_price'] as num).toDouble(),
      isSale: json["items"]['is_sale'],
      quantity: json["items"]['quantity'],
      totalPrice: (json["items"]['total_price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "items": {
        'id': id,
        'name': name,
        'image': image,
        'price': price,
        'sale_price': salePrice,
        'is_sale': isSale,
        'quantity': quantity,
        'total_price': totalPrice,
      },
    };
  }
}
