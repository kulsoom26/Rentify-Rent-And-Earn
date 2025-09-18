import 'dart:developer';

import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart'
    show SessionTokenKeys;
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';

class NotificationsServices {
  NotificationsServices._();

  static final NotificationsServices _instance = NotificationsServices._();

  factory NotificationsServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<bool> addNotificationToken({
    required String notificationId,
  }) async {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    Map<String, dynamic> requestBody = {
      "notificationId": notificationId,
    };

    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: WebUrls.kAddNotificationTokenUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
      requestBody: requestBody,
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log("Notification token added successfully: ${responseModel.data}");
      return true;
    } else {
      log("Error adding notification token: ${responseModel.statusDescription}");
      throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription,
      );
    }
  }

  Future<dynamic> getNotifications({int page = 1, int limit = 10}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    String url = "${WebUrls.kGetRenteeNotification}?page=$page&limit=$limit";

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: url,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log('responseee ------> $responseModel');

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data["data"];
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getNotificationsAdmin({int page = 1, int limit = 10}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    String url = "${WebUrls.kGetAdminNotification}?page=$page&limit=$limit";

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: url,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log('responseee ------> $responseModel');

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data["data"];
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }
}
