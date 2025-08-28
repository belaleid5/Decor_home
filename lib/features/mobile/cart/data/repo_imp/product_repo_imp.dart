import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/error/server_exceprion.dart';
import 'package:decor_app/core/network/internet_connection.dart';
import 'package:decor_app/features/mobile/cart/data/datasource/product_remote_datsource.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_product_model.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/product_repo.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  const ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, ProductDetailsModel>> getProductDetails(String productId) async {
    if (await networkInfo.isConnected) {
      try {
        final productDetails = await remoteDataSource.getProductDetails(productId);
        return Right(productDetails);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.errorMessageModel.message));
      }
    } else {
      return const Left(ServerFailure('No internet connection'));
    }
  }
}