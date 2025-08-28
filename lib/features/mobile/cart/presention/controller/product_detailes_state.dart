
import 'package:decor_app/core/utils/enums.dart';
import 'package:decor_app/features/mobile/cart/domain/entity/product_detalies_entity.dart';
import 'package:equatable/equatable.dart';



class ProductDetailsState extends Equatable {
  final ProductDetailsEntity? productDetails;
  final RequestState productState;
  final String productMessage;

  const ProductDetailsState({
    this.productDetails,
    this.productState = RequestState.loading,
    this.productMessage = "",
  });

  ProductDetailsState copyWith({
    ProductDetailsEntity? productDetails,
    RequestState? productState,
    String? productMessage,
  }) {
    return ProductDetailsState(
      productDetails: productDetails ?? this.productDetails,
      productState: productState ?? this.productState,
      productMessage: productMessage ?? this.productMessage,
    );
  }

  @override
  List<Object?> get props => [productDetails, productState, productMessage];
}
