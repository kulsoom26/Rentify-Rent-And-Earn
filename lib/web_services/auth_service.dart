import 'dart:convert';
import 'dart:developer';

import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';

import '../models/user_model.dart';

class AuthService {
  AuthService._();

  static final AuthService _instance = AuthService._();

  factory AuthService() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> signUpUser({required UserModel userModel}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kSignUpUrl,
      requestBody: userModel.toSignUpJson(),
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("signUpUser==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserTokenKey,
        tokenValue: responseModel.data["data"]["authToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["data"]["user"]),
      );
      return UserModel.fromJson(responseModel.data["data"]["user"]);
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> signInUser(
      {required String email, required String password}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kSignInUrl,
      requestBody: {
        "email": email,
        "password": password,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("signInUser==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserTokenKey,
        tokenValue: responseModel.data["data"]["authToken"],
      );

      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["data"]["user"]),
      );

      log("user data is -----------${responseModel.data['data']}");
      return UserModel.fromJson(responseModel.data["data"]["user"]);
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> forgotPassword({
    required String email,
  }) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kForgotPasswordOTPUrl,
      requestBody: {
        "email": email,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("forgotPassword==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> verifyOTP(
      {required String email, required String otp}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kVerifyOTPUrl,
      requestBody: {
        "email": email,
        "otp": otp,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("verifyOTP==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> createNewPassword(
      {required String email, required String newPassword}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kCreatePasswordUrl,
      requestBody: {
        "email": email,
        "password": newPassword,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("createNewPassword==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> signInWithSocial({required String idToken}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kSocialAuthUrl,
      requestBody: {
        "idToken": idToken,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );

    log("signInWithGoogle==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (responseModel.data["data"] is Map<String, dynamic>) {
        final dataMap = responseModel.data["data"] as Map<String, dynamic>;

        if (dataMap.containsKey("authToken")) {
          await _sessionManagement.saveSession(
            tokenKey: SessionTokenKeys.kUserTokenKey,
            tokenValue: dataMap["authToken"],
          );
        }
        if (dataMap.containsKey("user")) {
          await _sessionManagement.saveSession(
            tokenKey: SessionTokenKeys.kUserModelKey,
            tokenValue: jsonEncode(dataMap["user"]),
          );

          return UserModel.fromJson(dataMap["user"]);
        }
      }

      return responseModel.data["message"] ?? "Logged in via social account";
    }
    throw Exception(
      responseModel.data["message"] ?? responseModel.statusDescription,
    );
  }

  Future<dynamic> deleteAccount() async {
  ResponseModel responseModel = await _client.customRequest(
    'DELETE',
    url: WebUrls.kDeleteAccountUrl, 
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${await _sessionManagement.getSessionToken(tokenKey: SessionTokenKeys.kUserTokenKey)}',
    },
  );

  log("deleteAccount==================> $responseModel");

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    
    await _sessionManagement.removeSession(token: SessionTokenKeys.kUserTokenKey);

    return responseModel.data["message"] ?? "Account has been deleted successfully";
  }

  return responseModel.data["message"] ?? responseModel.statusDescription;
}

}
