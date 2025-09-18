import 'dart:developer';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';

import '../models/response_model.dart';
import '../utils/session_management/session_token_keys.dart';

class PaymentServices {
  PaymentServices._();

  static final PaymentServices _instance = PaymentServices._();

  factory PaymentServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<Map<String, dynamic>?> topUpWallet({required double amount,required bool isCustomer}) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url:  WebUrls.kCustomerTopUpWalletUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        requestBody: {
          "amount": amount,
        },
      );

      log("Top-Up Response: $responseModel");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data;
      }

      throw Exception(responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error in Top-Up: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> getWallet(bool isCustomer) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: isCustomer ? WebUrls.kCustomerGetWalletUrl : WebUrls.kRenterGetWalletUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("Get Wallet Response: $responseModel");

      if (responseModel.statusCode >= 200 && responseModel.statusCode < 300) {
        return responseModel.data;
      }

      throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription,
      );
    } catch (e) {
      log("Error in Get Wallet: $e");
      return null;
    }
  }
}
