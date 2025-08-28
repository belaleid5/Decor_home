import 'package:bloc/bloc.dart';
import 'package:decor_app/features/mobile/cart/domain/usecase/get_product_detailes_usecase.dart';
import 'package:decor_app/features/mobile/cart/presention/controller/product_detailes_state.dart';
import 'package:decor_app/core/utils/enums.dart';




class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetailsUsecase getProductDetails;

  ProductDetailsCubit(this.getProductDetails)
      : super(const ProductDetailsState());

  Future<void> fetchProductDetails(String productId) async {
    emit(state.copyWith(productState: RequestState.loading));
    final result = await getProductDetails(productId);
    result.fold(
      (failure) => emit(state.copyWith(
        productState: RequestState.error,
        productMessage: failure.message,
      )),
      (product) => emit(state.copyWith(
        productState: RequestState.loaded,
        productDetails: product,
      )),
    );
  }
}
