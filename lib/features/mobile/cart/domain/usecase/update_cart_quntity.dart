import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entites/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class UpdateCartQuantityUseCase extends BaseUseCase<void, CartEntity> {
  final CartRepository repository;

  UpdateCartQuantityUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(CartEntity params) {
    return repository.updateCartItemQuantity(
      productId: params.productId,
      quantity: params.quantity,
    );
  }
}