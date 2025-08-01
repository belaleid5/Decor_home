import 'package:bloc/bloc.dart';
import 'package:decor_app/features/mobile/cart/domain/entites/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/add_to_cart.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/core/utils/enums.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/cart_detailes_usecae.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/clear_aal_item_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/delete_producat_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/update_cart_quntity.dart';
import 'package:decor_app/features/mobile/cart/presention/controller/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartUseCase getCartUseCase;
  final AddToCartUseCase addToCartUseCase;
  final RemoveItemFromCartUseCase removeItemFromCartUseCase;
  final ClearCartUseCase clearCartUseCase;
  final UpdateCartQuantityUseCase updateCartQuantityUseCase;

  

  CartCubit(
    this.getCartUseCase,
    this.addToCartUseCase,
    this.removeItemFromCartUseCase,
    this.clearCartUseCase,
    this.updateCartQuantityUseCase,
  ) : super(const CartState());

  // جلب بيانات الكارت
  Future<void> getCartData() async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await getCartUseCase(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          cartState: RequestState.error,
          cartMessage: failure.message,
        ),
      ),
      (cartEntity) => emit(
        state.copyWith(cartState: RequestState.loaded, cartData: cartEntity),
      ),
    );
  }

  Future<void> addToCart(int productId, int quantity) async {
    emit(state.copyWith(addToCartState: RequestState.loading));
    final result = await addToCartUseCase(
      CartEntity(productId: productId, quantity: quantity),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          addToCartState: RequestState.error,
          addToCartMessage: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(addToCartState: RequestState.loaded)),
    );
  }



  Future<void> removeCartItem(int productId) async {
    emit(state.copyWith(removeItemState: RequestState.loading));
    final result = await removeItemFromCartUseCase(productId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          removeItemState: RequestState.error,
          removeItemMessage: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(removeItemState: RequestState.loaded)),
    );
  }


  Future<void> clearCartItems() async {
  emit(state.copyWith(clearCartState: RequestState.loading));
  final result = await clearCartUseCase(const NoParams());
  result.fold(
    (failure) => emit(state.copyWith(
      clearCartState: RequestState.error,
      clearCartMessage: failure.message,
    )),
    (_) => emit(state.copyWith(
      clearCartState: RequestState.loaded,
    )),
  );
}
Future<void> updateCartQuantity(int productId, int quantity) async {
  emit(state.copyWith(updateCartState: RequestState.loading));
  final result = await updateCartQuantityUseCase(
    CartEntity(productId: productId, quantity: quantity),
  );
  result.fold(
    (failure) => emit(state.copyWith(
      updateCartState: RequestState.error,
      updateCartMessage: failure.message,
    )),
    (_) => emit(state.copyWith(
      updateCartState: RequestState.loaded,
    )),
  );
}


}
