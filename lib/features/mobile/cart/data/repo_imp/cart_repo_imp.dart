import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/error/server_exceprion.dart';
import 'package:decor_app/core/network/internet_connection.dart';
import 'package:decor_app/features/mobile/cart/data/datasource/cart_local_datsource.dart';
import 'package:decor_app/features/mobile/cart/data/datasource/cart_remote_datasource.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_model.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;
  final CartLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  const CartRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, CartModel>> getCart() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCart = await remoteDataSource.getCart();
        localDataSource.cacheCart(remoteCart);
        return Right(remoteCart);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    } else {
      try {
        final localCart = await localDataSource.getLastCart();
        return Right(localCart);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    }
  }

  @override
  Future<Either<Failure, CartModel>> addToCart(String productId, int quantity) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.addToCart(productId, quantity);
        localDataSource.cacheCart(result);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    } else {
      return const Left(ServerFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, CartModel>> removeFromCart(String itemId) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.removeFromCart(itemId);
        localDataSource.cacheCart(result);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    } else {
      return const Left(ServerFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, CartModel>> updateCartItem(String itemId, int quantity) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.updateCartItem(itemId, quantity);
        localDataSource.cacheCart(result);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    } else {
      return const Left(ServerFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, CartModel>> clearCart() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.clearCart();
        localDataSource.cacheCart(result);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    } else {
      return const Left(ServerFailure('No internet connection'));
    }
  }
}

