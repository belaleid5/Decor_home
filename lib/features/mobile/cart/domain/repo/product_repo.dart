
import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/product_detalies_entity.dart';

abstract class ProductRepository {
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails(String productId);
}