// remove_item_from_cart_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:decor_app/core/error/faliure.dart';
import 'package:decor_app/core/usecase/base_usecase.dart';
import 'package:decor_app/features/mobile/cart/domain/repo/cart_repo.dart';

class RemoveItemFromCartUseCase extends BaseUseCase<void, int> {
  final CartRepository repository;

  RemoveItemFromCartUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int productId) {
    return repository.removeItemFromCart(productId);
  }
}
