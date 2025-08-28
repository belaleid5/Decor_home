import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/cart_entity.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class ClearCartUsecase implements BaseUseCase<CartEntity, NoParams> {
  final CartRepository repository;

  const ClearCartUsecase(this.repository);

  @override
  Future<Either<Failure, CartEntity>> call(NoParams params) async {
    return await repository.clearCart();
  }
}