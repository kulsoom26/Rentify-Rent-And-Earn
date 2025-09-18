import 'dart:developer';

import 'package:rental_app/models/booking_extension_model.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/product_services.dart';
import 'package:rental_app/web_services/profile_services.dart';
import 'package:rental_app/web_services/web_urls.dart';

class RequestProductServices {
  RequestProductServices._();

  static final RequestProductServices _instance = RequestProductServices._();

  factory RequestProductServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();
  final ProfileServices _profileServices = ProfileServices();
  final RenterProductServices _productServices = RenterProductServices();

  Future<List<RequestModelRenter>> getUserRequests() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetRequestUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (responseModel.data is Map<String, dynamic> &&
          responseModel.data.containsKey("data")) {
        var requests = responseModel.data["data"];

        if (requests is List) {
          requests = requests
              .where((request) =>
                  request is Map<String, dynamic> &&
                  request['status'] == 'pending')
              .toList();

          List<RequestModelRenter> requestList = [];

          for (var request in requests) {
            if (request is Map<String, dynamic>) {
              try {
                List<String> parsedDates = [];
                if (request.containsKey('dates') && request['dates'] is List) {
                  parsedDates = (request['dates'] as List)
                      .map((date) => date.toString())
                      .toList();
                }
                RequestModelRenter requestModel = RequestModelRenter.fromJson({
                  ...request,
                  'dates': parsedDates,
                });
                var productResponse = await _productServices
                    .getProductById(requestModel.productId);
                if (productResponse != null) {
                  requestModel =
                      requestModel.copyWith(productData: [productResponse]);
                }
                var customerResponse =
                    await _profileServices.getUserById(requestModel.customerId);
                if (customerResponse != null) {
                  requestModel =
                      requestModel.copyWith(customerData: [customerResponse]);
                }

                requestList.add(requestModel);
              } catch (e) {
                log("Error parsing request: $e");
              }
            } else {
              log("Invalid Request Format: $request");
            }
          }

          log("Final User Requests Response: ${requestList.toString()}");
          return requestList;
        } else {
          log("Error: 'data' is not a List as expected.");
          throw Exception("Invalid data format. 'data' is not a List.");
        }
      } else {
        log("Error: Response data is not in expected format.");
        throw Exception("Invalid response format.");
      }
    } else {
      log("Error: ${responseModel.statusDescription}");
      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    }
  }

  Future<List<RequestModelRenter>> getCustomerRequest() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetRequestCusstomerUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (responseModel.data is Map<String, dynamic> &&
          responseModel.data.containsKey("data")) {
        var requests = responseModel.data["data"];

        if (requests is List) {
          requests = requests
              .where((request) =>
                  request is Map<String, dynamic> &&
                  request['status'] == 'pending')
              .toList();

          List<RequestModelRenter> requestList = [];

          for (var request in requests) {
            if (request is Map<String, dynamic>) {
              try {
                List<String> parsedDates = [];
                if (request.containsKey('dates') && request['dates'] is List) {
                  parsedDates = (request['dates'] as List)
                      .map((date) => date.toString())
                      .toList();
                }
                RequestModelRenter requestModel = RequestModelRenter.fromJson({
                  ...request,
                  'dates': parsedDates,
                });
                var productResponse = await _productServices
                    .getProductById(requestModel.productId);
                if (productResponse != null) {
                  requestModel =
                      requestModel.copyWith(productData: [productResponse]);
                }
                // var customerResponse =
                //     await _profileServices.getCustomerById(requestModel.renterId);
                // if (customerResponse != null) {
                //   requestModel =
                //       requestModel.copyWith(customerData: [customerResponse]);
                // }

                requestList.add(requestModel);
              } catch (e) {
                log("Error parsing request: $e");
              }
            } else {
              log("Invalid Request Format: $request");
            }
          }

          log("Final User Requests Response: ${requestList.toString()}");
          return requestList;
        } else {
          log("Error: 'data' is not a List as expected.");
          throw Exception("Invalid data format. 'data' is not a List.");
        }
      } else {
        log("Error: Response data is not in expected format.");
        throw Exception("Invalid response format.");
      }
    } else {
      log("Error: ${responseModel.statusDescription}");
      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    }
  }

  Future<bool> updateRequest({
    required String requestId,
    required String status,
    String? signatureRenter,
    List<String>? productImageBefore,
  }) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    Map<String, dynamic> requestBody = {
      "status": status,
    };

    if (signatureRenter != null) {
      requestBody["signatureRenter"] = signatureRenter;
    }
    if (productImageBefore != null) {
      requestBody["productImageBefore"] = productImageBefore;
    }

    ResponseModel responseModel = await _client.customRequest(
      'PATCH',
      url: "${WebUrls.kUpdateRequestUrl}/$requestId",
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
      requestBody: requestBody,
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log("Request updated successfully: ${responseModel.data}");
      return true;
    } else {
      log("Error updating request: ${responseModel.statusDescription}");
      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    }
  }

  Future<bool> acceptRequest({
    required String requestId,
    required String signatureRenter,
    required List<String> productImageBefore,
  }) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    final String url = "${WebUrls.kAcceptRequestUrl}/$requestId/accept";

    Map<String, dynamic> requestBody = {
      "signatureRenter": signatureRenter,
      "productImageBefore": productImageBefore,
    };

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: url,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
      requestBody: requestBody,
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log("Request accepted successfully: ${responseModel.data}");
      return true;
    } else {
      log("Error accepting request: ${responseModel.statusDescription}");
      throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription,
      );
    }
  }

  Future<bool> extendBooking({
    required String bookingId,
    required List<String> dates,
  }) async {
    // 1. Retrieve stored token
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    final String url = "${WebUrls.kExtendBookingUrl}/$bookingId/extend";
    Map<String, dynamic> requestBody = {
      "dates": dates,
    };

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: url,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      requestBody: requestBody,
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log("Booking extended successfully: ${responseModel.data}");
      return true;
    } else {
      log("Error extending booking: ${responseModel.statusDescription}");
      throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription,
      );
    }
  }

  Future<List<BookingExtensionModel>> getBookingExtensions() async {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kRenterExtensionRequestsUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (responseModel.data is Map<String, dynamic>) {
        final data = responseModel.data["data"];
        if (data is Map<String, dynamic> &&
            data.containsKey("bookingExtensions")) {
          final bookingExtensions = data["bookingExtensions"];
          if (bookingExtensions is List) {
            return bookingExtensions
                .map((e) => BookingExtensionModel.fromJson(e))
                .where((ext) => ext.status == "pending")
                .toList();
          }
        }
      }
    }

    throw Exception(
      responseModel.data["message"] ?? responseModel.statusDescription,
    );
  }

  Future<bool> declineBookingExtension(String extensionId) async {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );
    final String url =
        "${WebUrls.kRenterExtensionRequestsUrl}/$extensionId/reject";

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: url,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    } else {
      throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription,
      );
    }
  }

  Future<bool> acceptBookingExtension(String extensionId) async {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    final String url =
        "${WebUrls.kRenterExtensionRequestsUrl}/$extensionId/accept";

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: url,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    } else {
      throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription,
      );
    }
  }
}
