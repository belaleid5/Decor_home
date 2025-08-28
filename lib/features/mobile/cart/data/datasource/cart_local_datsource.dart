import 'dart:convert';
import 'package:decor_app/core/error/server_exceprion.dart';
import 'package:decor_app/core/network/error_message_model.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class CartLocalDataSource {
  Future<CartModel> getLastCart();
  Future<void> cacheCart(CartModel cartToCache);
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final SharedPreferences sharedPreferences;

  const CartLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<CartModel> getLastCart() async {
    final jsonString = sharedPreferences.getString('CACHED_CART');
    if (jsonString != null) {
      return CartModel.fromJson(json.decode(jsonString));
    } else {
      throw  ServerException(errorMessageModel: ErrorMessageModel(message: 'No cached cart found'));
    }
  }

  @override
  Future<void> cacheCart(CartModel cartToCache) async {
    await sharedPreferences.setString(
      'CACHED_CART',
      json.encode(cartToCache.toJson()),
    );
  }
}