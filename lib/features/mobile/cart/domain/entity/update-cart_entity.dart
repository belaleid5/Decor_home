import 'package:equatable/equatable.dart';

class UpdateCartItemParamsEntity extends Equatable {
  final String itemId;
  final int quantity;

  const UpdateCartItemParamsEntity({
    required this.itemId,
    required this.quantity,
  });

  @override
  List<Object> get props => [itemId, quantity];
}