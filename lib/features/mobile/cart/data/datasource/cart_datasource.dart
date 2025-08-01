import 'package:decor_app/core/network/api_constant.dart';
import 'package:decor_app/core/network/dio_client.dart';
import 'package:decor_app/core/services/service_locator.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_model,.dart';

abstract class CartRemoteDataSource {
  Future<void> addToCart({required int productId, required int quantity});
  Future<CartModel> getCart();

  Future<void> removeItemFromCart(int productId); // الجديد
  Future<void> clearCart(); // حذف الكل
  Future<void> updateCartItemQuantity({
    required int productId,
    required int quantity,
  });
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  CartRemoteDataSourceImpl();

  @override
  Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    await sl<DioClient>().post(
      ApiConstant.addToCart,
      data: {'product_id': productId, 'quantity': quantity},
    );
  }

  @override
  Future<CartModel> getCart() async {
    final response = await sl<DioClient>().get(ApiConstant.getCart);
    return CartModel.fromJson(response.data);
  }

  @override
  Future<void> removeItemFromCart(int productId) async {
    await sl<DioClient>().delete(
      ApiConstant.deleteItemFromCart,
      data: {"product_id": productId},
    );
  }
  
  @override
Future<void> clearCart() async {
  await sl<DioClient>().delete(ApiConstant.clearCart,
    ); 
}

  
  @override
Future<void> updateCartItemQuantity({
  required int productId,
  required int quantity,
}) async {
  await sl<DioClient>().put(
    ApiConstant.updateCart, 
    data: {
      "product_id": productId,
      "quantity": quantity,
    },
  );
}

}
  