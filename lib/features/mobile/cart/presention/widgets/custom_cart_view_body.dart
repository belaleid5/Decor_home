// custom_cart_view_body.dart
import 'package:decor_app/features/mobile/cart/presention/controller/cart_cubit.dart';
import 'package:decor_app/features/mobile/cart/presention/widgets/cart_item.dart';
import 'package:decor_app/features/mobile/cart/presention/widgets/custom_app_bar_cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:decor_app/core/utils/enums.dart';

class CustomCartViewBody extends StatelessWidget {
  const CustomCartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {
        if (state.cartState == RequestState.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.cartMessage), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        return CustomScrollView(
          slivers: [
            const CustomCartAppBar(),
            _buildCartContent(context, state),
          ],
        );
      },
    );
  }

  Widget _buildCartContent(BuildContext context, CartState state) {
    switch (state.cartState) {
      case RequestState.initial:
        return const SliverFillRemaining(
          child: Center(child: Text("جاري التحميل...")),
        );
      case RequestState.loading:
        return const SliverFillRemaining(
          child: Center(child: CircularProgressIndicator()),
        );
      case RequestState.loaded:
        if (state.cart == null || state.cart!.items.isEmpty) {
          return _buildEmptyCart(context);
        }
        return _buildCartList(context, state);
      case RequestState.error:
        return _buildErrorWidget(context, state.cartMessage);
    }
  }

  Widget _buildCartList(BuildContext context, CartState state) {
    final cart = state.cart!;
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index < cart.items.length) {
            return CartItem(cartItem: cart.items[index]);
          } else {
            return _buildCartSummary(context, cart.totalPrice, cart.items.length);
          }
        },
        childCount: cart.items.length + 1,
      ),
    );
  }

  Widget _buildCartSummary(BuildContext context, double totalPrice, int count) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text("إجمالي العناصر: $count"),
          Text("إجمالي السعر: \$${totalPrice.toStringAsFixed(2)}"),
          ElevatedButton(
            onPressed: () {},
            child: const Text("متابعة الشراء"),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) => const SliverFillRemaining(
        child: Center(child: Text("سلتك فارغة")),
      );

  Widget _buildErrorWidget(BuildContext context, String message) => SliverFillRemaining(
        child: Center(child: Text("خطأ: $message")),
      );
}
