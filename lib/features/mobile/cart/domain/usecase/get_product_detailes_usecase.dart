import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/product_detalies_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/product_repo.dart';

class GetProductDetailsUsecase implements BaseUseCase<ProductDetailsEntity, String> {
  final ProductRepository repository;

  const GetProductDetailsUsecase(this.repository);

  @override
  Future<Either<Failure, ProductDetailsEntity>> call(String productId) async {
    return await repository.getProductDetails(productId);
  }
}