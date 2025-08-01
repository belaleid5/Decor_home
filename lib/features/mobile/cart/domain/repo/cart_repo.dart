import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/features/mobile/cart/domain/entites/cart_entity.dart';

abstract class CartRepository {
  Future<Either<Failure, void>> addToCart({required int productId, required int quantity});
  Future<Either<Failure, CartEntity>> getCart();
  
  Future<Either<Failure, void>> removeItemFromCart(int productId); // الجديد
  Future<Either<Failure, void>> clearCart(); // حذف الكل
  Future<Either<Failure, void>> updateCartItemQuantity({
    required int productId,
    required int quantity,
  });
  
  
}
