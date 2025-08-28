import 'package:decor_app/core/error/server_exceprion.dart';
import 'package:decor_app/core/network/api_constant.dart';
import 'package:decor_app/core/network/dio_client.dart';
import 'package:decor_app/core/network/error_message_model.dart';
import 'package:decor_app/core/services/service_locator.dart';
import 'package:decor_app/features/mobile/cart/data/models/cart_product_model.dart';
import 'package:dio/dio.dart';



abstract class ProductRemoteDataSource {
  Future<ProductDetailsModel> getProductDetails(String productId);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {


  const ProductRemoteDataSourceImpl();

  @override
  Future<ProductDetailsModel> getProductDetails(String productId) async {
    ;

    try {
      final response = await sl<DioClient>().get(ApiConstant.detailProduct);
      return ProductDetailsModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response != null) {
        print('Server Error: ${e.response?.statusCode} - ${e.response?.data}');
        throw ServerException(errorMessageModel: ErrorMessageModel(message: 'Failed to get product details. Status code: ${e.response?.statusCode}'));
      } else {
        print('Network Error: ${e.message}');
        throw ServerException(errorMessageModel: ErrorMessageModel(message: 'Network error occurred. Please check your connection.'));
      }
    } catch (e) {
      print('Unexpected Error: $e');
      throw ServerException(errorMessageModel: ErrorMessageModel(message: 'An unexpected error occurred.'));
    }
  }
}
