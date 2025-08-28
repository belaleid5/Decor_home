import 'package:decor_app/features/mobile/cart/data/models/cart_item_model.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';

class CartModel extends CartEntity {
  const CartModel({
    required super.items,
    required super.totalPrice,
    required super.totalItems,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List? ?? [];
    final items = itemsList
        .map((item) => CartItemModel.fromJson(item))
        .cast<CartItemModel>()
        .toList();

    return CartModel(
      items: items,
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      totalItems: items.fold(0, (sum, item) => sum + item.quantity),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => (item as CartItemModel).toJson()).toList(),
      'total_price': totalPrice,
    };
  }
}