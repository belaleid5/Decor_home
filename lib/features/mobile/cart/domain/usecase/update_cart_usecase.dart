import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/update-cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class UpdateCartItemUsecase implements BaseUseCase<CartEntity, UpdateCartItemParamsEntity> {
  final CartRepository repository;

  const UpdateCartItemUsecase(this.repository);

  @override
  Future<Either<Failure, CartEntity>> call(UpdateCartItemParamsEntity params) async {
    return await repository.updateCartItem(params.itemId, params.quantity);
  }
}