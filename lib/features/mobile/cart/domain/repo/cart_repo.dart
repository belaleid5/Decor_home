import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';

abstract class CartRepository {
  Future<Either<Failure, CartEntity>> getCart();
  Future<Either<Failure, CartEntity>> addToCart(String productId, int quantity);
  Future<Either<Failure, CartEntity>> removeFromCart(String itemId);
  Future<Either<Failure, CartEntity>> updateCartItem(String itemId, int quantity);
  Future<Either<Failure, CartEntity>> clearCart();
}