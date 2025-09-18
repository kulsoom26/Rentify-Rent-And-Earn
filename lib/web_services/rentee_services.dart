import 'dart:convert';
import 'dart:developer';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/models/notification_model.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/models/renter_model.dart';
import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/models/wanter_item_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';

import '../models/user_model.dart';

class RenteeServices {
  RenteeServices._();

  static final RenteeServices _instance = RenteeServices._();

  factory RenteeServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> switchRole() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: WebUrls.kSwitchRoleUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log("responsee==================> $responseModel");
    final message = responseModel.data["message"];
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (message is Map) {
        if (message["user"] != null &&
            message["message"] ==
                "Role added as renter you can create a new Product now.") {
          await _sessionManagement.saveSession(
            tokenKey: SessionTokenKeys.kUserTokenKey,
            tokenValue: message["user"]["authToken"],
          );
          await _sessionManagement.saveSession(
            tokenKey: SessionTokenKeys.kUserModelKey,
            tokenValue: jsonEncode(message["user"]["user"]),
          );
          return UserModel.fromJson(message["user"]["user"]);
        }
      } else if (message is List) {
        return "Already a user";
      }
    }
    return responseModel.data["message"]["message"] ??
        responseModel.statusDescription;
  }

  Future<dynamic> getProfile() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetCustomerProfileUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log("responsee==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["message"]["user"]),
      );

      return UserModel.fromJson(responseModel.data["message"]["user"]);
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getRenterProfile({required String id}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: "${WebUrls.kGetRenterProfileUrl}/$id",
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log('responseee ------> $responseModel');

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return Renter.fromJson(responseModel.data["data"]);
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> updateProfile({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'PATCH',
      url: WebUrls.kUpdateCustomerProfileUrl,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["message"]["data"]),
      );
      return UserModel.fromJson(responseModel.data["message"]["data"]);
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getAllProducts() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetAllProductsUrl,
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
      url: "${WebUrls.kSearchProductUrl}/$query",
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
      url: WebUrls.kFilterProductsUrl,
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
      url: "${WebUrls.kGetSpecificProductUrl}/$id",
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

  Future<dynamic> addRequest({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kAddRequest,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return "Added";
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> toggleFavProduct({required String id}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: "${WebUrls.kToggleFavUrl}/$id",
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return "done";
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getFavProducts() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetFavProductsUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      var message = responseModel.data["message"];

      if (message is Map<String, dynamic> &&
          message.containsKey("favProducts")) {
        var favProductsData = message["favProducts"];

        if (favProductsData is List) {
          try {
            return favProductsData.map((e) => Product.fromJson(e)).toList();
          } catch (e) {
            return "Error parsing favProducts: $e";
          }
        } else {
          return "Invalid response format: 'favProducts' is not a list";
        }
      } else {
        return "Invalid response format: 'message' does not contain 'favProducts'";
      }
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> addWantedItem({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kAddWantedItemUrl,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return WantedItem.fromJson(responseModel.data["message"]);
    }
    return responseModel.statusDescription;
  }

  Future<dynamic> getWantedItems() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetWantedItemsUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["wantedItems"] as List)
          .map((e) => WantedItem.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getBookings() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kBookingsUrl,
      requestHeader: {'Authorization': 'Baerer $token'},
    );
    log("responsee ----------  $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["data"] as List)
          .map((e) => Booking.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> updateBooking({
  required Map<String, dynamic> body,
  required String id,
}) async {
  try {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'PATCH',
      url: "${WebUrls.kUpdateBookingUrl}/$id",
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token' 
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log("Booking updated successfully for ID: $id", name: "updateBooking");
      return "Updated";
    } else {
      log("Failed to update booking. Status: ${responseModel.statusCode}, Description: ${responseModel.statusDescription}",
          name: "updateBooking");
      return responseModel.statusDescription;
    }
  } catch (e, stackTrace) {
    log("Exception in updateBooking: $e", name: "updateBooking", error: e, stackTrace: stackTrace);
    return "An error occurred while updating booking";
  }
}

  Future<void> addReview({required Map<String, dynamic> reviewData}) async {
  try {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kAddReviewUrl, 
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      requestBody: reviewData,
    );

    log("Add Review Response: $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return; 
    }

    throw Exception(responseModel.data["message"] ?? responseModel.statusDescription);
  } catch (e) {
    log("Error adding review: $e");
    throw Exception(e.toString());
  }
}


  Future<dynamic> getRenteeNotifications() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetRenteeNotification,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log('responseee ------> $responseModel');

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      var notificationsJson =
          responseModel.data["data"]["notifications"] as List;
      return notificationsJson
          .map((json) => NotificationsModel.fromJson(json))
          .toList();
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }
}
