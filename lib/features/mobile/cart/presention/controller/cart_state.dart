part of 'cart_cubit.dart';

class CartState extends Equatable {
  final CartEntity? cart;
  final RequestState cartState;
  final String cartMessage;

  const CartState({
    this.cart,
    this.cartState = RequestState.loading,
    this.cartMessage = "",
  });

  CartState copyWith({
    CartEntity? cart,
    RequestState? cartState,
    String? cartMessage,
  }) {
    return CartState(
      cart: cart ?? this.cart,
      cartState: cartState ?? this.cartState,
      cartMessage: cartMessage ?? this.cartMessage,
    );
  }

  @override
  List<Object?> get props => [cart, cartState, cartMessage];
}
