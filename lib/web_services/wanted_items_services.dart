
import 'dart:developer';

import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';

import '../models/wanted_items_model.dart';

class WantedItemsServices {
  WantedItemsServices._();

  static final WantedItemsServices _instance = WantedItemsServices._();

  factory WantedItemsServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> getWantedItems() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetAllWantedItemsUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );


    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      log("Wanted Items Response: Response: $responseModel");
      return (responseModel.data["wantedItems"] as List)
          .map((e) => WantedItem.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

}
