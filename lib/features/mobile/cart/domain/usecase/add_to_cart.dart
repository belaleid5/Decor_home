import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entites/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class AddToCartUseCase extends BaseUseCase<void, CartEntity> {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(CartEntity params) async {
    return await repository.addToCart(
      productId: params.productId,
      quantity: params.quantity,
    );
  }
}
