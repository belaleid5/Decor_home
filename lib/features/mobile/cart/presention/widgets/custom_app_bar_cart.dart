// custom_app_bar_cart.dart
import 'package:decor_app/features/mobile/cart/presention/controller/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomCartAppBar extends StatelessWidget {
  const CustomCartAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          final count = state.cart?.items.length ?? 0;
          return Text("Cart ($count)");
        },
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: () => context.read<CartCubit>().fetchCart(),
        ),
        IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () => context.read<CartCubit>().clearAll(),
        ),
      ],
    );
  }
}
