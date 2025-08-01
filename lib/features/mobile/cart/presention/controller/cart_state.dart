import 'package:decor_app/core/utils/enums.dart';
import 'package:decor_app/features/mobile/cart/domain/entites/cart_entity.dart';
import 'package:equatable/equatable.dart';

class CartState extends Equatable {
  final CartEntity? cartData;
  final RequestState cartState;
  final String cartMessage;
  final RequestState removeItemState;
  final String removeItemMessage;
  final RequestState clearCartState;
  final String clearCartMessage;
  final RequestState updateCartState;
  final String updateCartMessage;

  final RequestState addToCartState;
  final String addToCartMessage;

  const CartState({
    this.cartData,
    this.cartState = RequestState.loading,
    this.cartMessage = '',
    this.addToCartState = RequestState.loading,
    this.addToCartMessage = '',
    this.removeItemState = RequestState.loading,
    this.removeItemMessage = '',
    this.clearCartState = RequestState.loading,
    this.clearCartMessage = '',
    this.updateCartState = RequestState.loading,
    this.updateCartMessage = '',
  });

  CartState copyWith({
    CartEntity? cartData,
    RequestState? cartState,
    String? cartMessage,
    RequestState? addToCartState,
    String? addToCartMessage,
    RequestState? removeItemState,
    String? removeItemMessage,
    RequestState? clearCartState,
    String? clearCartMessage,
    RequestState? updateCartState,
    String? updateCartMessage,
  }) {
    return CartState(
      cartData: cartData ?? this.cartData,
      cartState: cartState ?? this.cartState,
      cartMessage: cartMessage ?? this.cartMessage,
      addToCartState: addToCartState ?? this.addToCartState,
      addToCartMessage: addToCartMessage ?? this.addToCartMessage,
      removeItemState: removeItemState ?? this.removeItemState,
      removeItemMessage: removeItemMessage ?? this.removeItemMessage,
      clearCartState: clearCartState ?? this.clearCartState,
      clearCartMessage: clearCartMessage ?? this.clearCartMessage,
      updateCartState: updateCartState ?? this.updateCartState, 
      updateCartMessage: updateCartMessage ?? this.updateCartMessage,
    );
  }

  @override
  List<Object?> get props => [
    cartData,
    cartState,
    cartMessage,
    addToCartState,
    addToCartMessage,
    removeItemState,
    removeItemMessage,
    clearCartState,
    clearCartMessage,
    updateCartState,
    updateCartMessage,
  ];
}
