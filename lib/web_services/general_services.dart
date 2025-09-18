import 'dart:developer';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';
 

class GeneralServices {
  GeneralServices._();

  static final GeneralServices _instance = GeneralServices._();

  factory GeneralServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();
  Future<dynamic> getAllProducts() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetAllProductsGeneralUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["message"] as List)
          .map((e) => ProductDetailModel.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> searchProducts({required String query}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: "${WebUrls.kSearchProductGeneralUrl}/$query",
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["data"] as List)
          .map((e) => Product.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> filterProducts({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kFilterProductsGeneralUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["data"] as List)
          .map((e) => ProductDetailModel.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> viewProductDetail({required String id}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: "${WebUrls.kGetSpecificProductGeneralUrl}/$id",
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log(responseModel.data.toString());
      return ProductDetailResponse(
        productDetail:
            ProductDetailModel.fromJson(responseModel.data["data"]["product"]),
        topProducts: (responseModel.data["data"]["topProducts"] as List)
            .map((e) => Product.fromJson(e))
            .toList(),
      );
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<List<String>?> getNotificationIds(String id) async {
  final token = await _sessionManagement.getSessionToken(
    tokenKey: SessionTokenKeys.kUserTokenKey,
  );

  ResponseModel responseModel = await _client.customRequest(
    'GET',
    url: "${WebUrls.kGetNotificationsIdUrl}/$id/notificationIds", 
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Baerer $token',
    },
  );

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    final List<dynamic> ids = responseModel.data['data']['notificationIds'];
    return ids.cast<String>();
  }

  return null; 
}

  
}
