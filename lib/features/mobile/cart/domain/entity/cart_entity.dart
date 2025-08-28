
import 'package:decor_app/features/mobile/cart/domain/entity/cart_item_entity.dart';
import 'package:equatable/equatable.dart';

class CartEntity extends Equatable {
  final List<CartItemEntity> items;
  final double totalPrice;
  final int totalItems;

  const CartEntity({
    required this.items,
    required this.totalPrice,
    required this.totalItems,
  });

  const CartEntity.empty()
      : items = const [],
        totalPrice = 0.0,
        totalItems = 0;

  CartEntity copyWith({
    List<CartItemEntity>? items,
    double? totalPrice,
    int? totalItems,
  }) {
    return CartEntity(
      items: items ?? this.items,
      totalPrice: totalPrice ?? this.totalPrice,
      totalItems: totalItems ?? this.totalItems,
    );
  }

  @override
  List<Object> get props => [items, totalPrice, totalItems];
}

