import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/add_to_cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class AddToCartUseCase
    implements BaseUseCase<CartEntity, AddToCartParamsEntity> {
  final CartRepository repository;

  const AddToCartUseCase(this.repository);

  @override
  Future<Either<Failure, CartEntity>> call(AddToCartParamsEntity params) async {
    return await repository.addToCart(params.productId, params.quantity);
  }
}
