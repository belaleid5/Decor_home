import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/features/mobile/cart/data/datasource/cart_datasource.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_model,.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> addToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      await remoteDataSource.addToCart(
        productId: productId,
        quantity: quantity,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, CartModel>> getCart() async {
    try {
      final cartModel = await remoteDataSource.getCart();
      return Right(cartModel);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }




  @override
Future<Either<Failure, void>> removeItemFromCart(int productId) async {
  try {
    await remoteDataSource.removeItemFromCart(productId);
    return const Right(null);
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}




 @override
Future<Either<Failure, void>> clearCart() async {
  try {
    await remoteDataSource.clearCart();
    return const Right(null);
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}



  @override
Future<Either<Failure, void>> updateCartItemQuantity({
  required int productId,
  required int quantity,
}) async {
  try {
    await remoteDataSource.updateCartItemQuantity(
      productId: productId,
      quantity: quantity,
    );
    return const Right(null);
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}





}
