import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class RemoveFromCartUsecase implements BaseUseCase<CartEntity, String> {
  final CartRepository repository;

  const RemoveFromCartUsecase(this.repository);

  @override
  Future<Either<Failure, CartEntity>> call(String itemId) async {
    return await repository.removeFromCart(itemId);
  }
}