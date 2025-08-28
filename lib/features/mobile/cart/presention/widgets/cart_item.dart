// cart_item.dart
import 'package:decor_app/features/mobile/cart/domain/entity/cart_item_entity.dart';
import 'package:decor_app/features/mobile/cart/presention/controller/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartItem extends StatelessWidget {
  final CartItemEntity cartItem;

  const CartItem({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: cartItem.image != null
          ? Image.network(cartItem.image)
          : const Icon(Icons.shopping_bag),
      title: Text(cartItem.name),
      subtitle: Text("الكمية: ${cartItem.quantity} - \$${cartItem.price}"),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.read<CartCubit>().addItem(cartItem.productId, 1),
          ),
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () {
              if (cartItem.quantity > 1) {
                context.read<CartCubit>().updateItem(cartItem.id, cartItem.quantity - 1);
              } else {
                context.read<CartCubit>().removeItem(cartItem.id);
              }
            },
          ),
        ],
      ),
    );
  }
}
