import 'package:bloc/bloc.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/core/utils/enums.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/add_to_cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/update-cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/add_to_cart.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/clear_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/get_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/remove_from_cart_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/update_cart_usecase.dart';
import 'package:equatable/equatable.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartUsecase getCart;
  final AddToCartUseCase addToCart;
  final RemoveFromCartUsecase removeFromCart;
  final UpdateCartItemUsecase updateCartItem;
  final ClearCartUsecase clearCart;

  CartCubit({
    required this.getCart,
    required this.addToCart,
    required this.removeFromCart,
    required this.updateCartItem,
    required this.clearCart,
  }) : super(const CartState());

  Future<void> fetchCart() async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await getCart(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          cartState: RequestState.error,
          cartMessage: failure.message,
        ),
      ),
      (cart) =>
          emit(state.copyWith(cartState: RequestState.loaded, cart: cart)),
    );
  }

  Future<void> addItem(String productId, int quantity) async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await addToCart(
      AddToCartParamsEntity(productId: productId, quantity: quantity),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          cartState: RequestState.error,
          cartMessage: failure.message,
        ),
      ),
      (cart) =>
          emit(state.copyWith(cartState: RequestState.loaded, cart: cart)),
    );
  }

  Future<void> removeItem(String itemId) async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await removeFromCart(itemId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          cartState: RequestState.error,
          cartMessage: failure.message,
        ),
      ),
      (cart) =>
          emit(state.copyWith(cartState: RequestState.loaded, cart: cart)),
    );
  }

  Future<void> updateItem(String itemId, int quantity) async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await updateCartItem(
      UpdateCartItemParamsEntity(itemId: itemId, quantity: quantity),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          cartState: RequestState.error,
          cartMessage: failure.message,
        ),
      ),
      (cart) =>
          emit(state.copyWith(cartState: RequestState.loaded, cart: cart)),
    );
  }

  Future<void> clearAll() async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await clearCart(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          cartState: RequestState.error,
          cartMessage: failure.message,
        ),
      ),
      (cart) =>
          emit(state.copyWith(cartState: RequestState.loaded, cart: cart)),
    );
  }
}
