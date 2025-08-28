// cart_screen.dart
import 'package:decor_app/core/services/service_locator.dart';
import 'package:decor_app/features/mobile/cart/presention/controller/cart_cubit.dart';
import 'package:decor_app/features/mobile/cart/presention/widgets/custom_cart_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CartCubit>()..fetchCart(),
      child: const Scaffold(
        body: CustomCartViewBody(),
      ),
    );
  }
}
