import 'package:decor_app/features/mobile/cart/presention/widgets/custom_cart_view_body.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomCartViewBody()
    );
  }
}

