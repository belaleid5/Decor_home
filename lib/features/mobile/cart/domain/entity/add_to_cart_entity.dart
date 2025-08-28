import 'package:equatable/equatable.dart';

class AddToCartParamsEntity extends Equatable {
  final String productId;
  final int quantity;

  const AddToCartParamsEntity({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object> get props => [productId, quantity];
}