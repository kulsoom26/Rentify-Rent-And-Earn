import 'dart:developer';
import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';

class RenterProductServices {
  RenterProductServices._();

  static final RenterProductServices _instance = RenterProductServices._();

  factory RenterProductServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<List<ProductModelRenter>> getAllProducts() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetAllRenterProductsUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    // log("Products Response: $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (responseModel.data is Map<String, dynamic>) {
        var message = responseModel.data["message"];
        if (message is Map<String, dynamic> &&
            message.containsKey("products")) {
          var products = message["products"];
          if (products is List) {
            return products
                .map((e) => ProductModelRenter.fromJson(e))
                .where((product) => product.status == "approved")
                .toList();
          }
        }
      }
    }

    throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription);
  }

  Future<ProductModelRenter?> addProduct(
      {required Map<String, dynamic> body}) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kAddProductUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        requestBody: body,
      );

      log("Add Product Response: $responseModel");
      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return ProductModelRenter.fromJson(responseModel.data["product"]);
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error adding product: $e");
      return null;
    }
  }

  Future<ProductModelRenter?> updateProduct({
    required String productId,
    required Map<String, dynamic> updateData,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      ResponseModel responseModel = await _client.customRequest(
        'PATCH',
        url: '${WebUrls.kUpdateProductUrl}/$productId',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        requestBody: updateData,
      );

      log("Update Product Response: $responseModel");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return ProductModelRenter.fromJson(responseModel.data["product"]);
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error updating product: $e");
      return null;
    }
  }

  Future<bool> deleteProduct(String productId) async {
  try {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    ResponseModel responseModel = await _client.customRequest(
      'DELETE',
      url: '${WebUrls.kDeleteProductUrl}/$productId',
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    log("Delete Product Response: $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      final responseData = responseModel.data;

      if (responseData is Map<String, dynamic> &&
          responseData.containsKey("message") &&
          responseData["message"] == "Product deleted successfully.") {
        return true;
      }

      log("Unexpected response format or message: $responseData");
      return false;
    }

    return false;
  } catch (e) {
    log("Error deleting product: $e");
    return false;
  }
}


  Future<Map<String, dynamic>?> getProductById(String productId) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: '${WebUrls.kGetSingleProductUrl}/$productId',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        var responseData = responseModel.data; // Extract the main data
        if (responseData is Map<String, dynamic> &&
            responseData.containsKey("data")) {
          var productData = responseData["data"]["product"];

          if (productData is Map<String, dynamic>) {
            // log("Response Returned: ${productData["name"]}, ${productData["location"]}, ${productData["images"]}");

            return {
              "name": productData["name"] ?? "",
              "location": productData["location"] ?? "",
              "images": productData["images"] ?? [],
              "priceTotal": productData["priceTotal"] ?? 0
            };
          } else {
            log("Error: productData is not a Map<String, dynamic>, it's a ${productData.runtimeType}");
            throw Exception('Invalid product data format');
          }
        }
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error fetching product by ID: $e");
      return null;
    }
  }

  Future<bool> addCustomerSupport({required Map<String, dynamic> supportData}) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kAddCustomerSupportUrl, 
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        requestBody: supportData,
      );

      log("Customer Support Response: $responseModel");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return true; 
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error adding customer support: $e");
      return false;
    }
  }

    Future<bool> reportProduct({
    required String productId,
    required String reason,
    required String detail,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      Map<String, dynamic> requestBody = {
        "reason": reason,
        "detail": detail,
      };

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: '${WebUrls.kAddReportUrl}/$productId/report',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        requestBody: requestBody,
      );

      log("Report Product Response: $responseModel");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return true;
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error reporting product: $e");
      return false;
    }
  }

  
}
