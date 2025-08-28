import 'dart:convert';
import 'package:decor_app/core/error/server_exceprion.dart';
import 'package:decor_app/core/network/api_constant.dart';
import 'package:decor_app/core/network/dio_client.dart';
import 'package:decor_app/core/network/error_message_model.dart';
import 'package:decor_app/core/services/service_locator.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_model.dart';
import 'package:http/http.dart' as http;

abstract class CartRemoteDataSource {
  Future<CartModel> getCart();
  Future<CartModel> addToCart(String productId, int quantity);
  Future<CartModel> removeFromCart(String itemId);
  Future<CartModel> updateCartItem(String itemId, int quantity);
  Future<CartModel> clearCart();
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {


  const CartRemoteDataSourceImpl();

  @override
  Future<CartModel> getCart() async {
    final response = await sl<DioClient>().get(ApiConstant.detailProduct);

    if (response.statusCode == 200) {
      return CartModel.fromJson(json.decode(response.data));
    } else {
      throw  ServerException(errorMessageModel: ErrorMessageModel(message: 'Failed to get cart'));
    }
  }

  @override
  Future<CartModel> addToCart(String productId, int quantity) async {
    final response = await sl<DioClient>().post(
      ApiConstant.addToCart,
      data: json.encode({
        'product_id': productId,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return CartModel.fromJson(json.decode(response.data));
    } else {
      throw  ServerException(errorMessageModel: ErrorMessageModel(message: 'Failed to add to cart'));
    }
  }

  @override
  Future<CartModel> removeFromCart(String itemId) async {
    final response = await sl<DioClient>().delete(
           ApiConstant.deleteItemFromCart,
    );

    if (response.statusCode == 200) {
      return CartModel.fromJson(json.decode(response.data));
    } else {
      throw  ServerException(errorMessageModel: ErrorMessageModel(message: 'Failed to remove from cart'));
    }
  }

  @override
  Future<CartModel> updateCartItem(String itemId, int quantity) async {
    final response = await sl<DioClient>().put(
      ApiConstant.updateCart,
      data: json.encode({'quantity': quantity}),
    );

    if (response.statusCode == 200) {
      return CartModel.fromJson(json.decode(response.data));
    } else {
      throw  ServerException(errorMessageModel: ErrorMessageModel(message: 'Failed to update cart item'));
    }
  }

  @override
  Future<CartModel> clearCart() async {
    final response = await sl<DioClient>().delete(
      ApiConstant.clearCart,
    );

   

    if (response.statusCode == 200) {
      return CartModel.fromJson(json.decode(response.data));
    } else {
      throw  ServerException(errorMessageModel: ErrorMessageModel(message: 'Failed to clear cart'));
    }
  }
}