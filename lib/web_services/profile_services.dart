import 'dart:developer';

import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';
import '../utils/session_management/session_management.dart';

class ProfileServices {
  ProfileServices._();

  static final ProfileServices _instance = ProfileServices._();

  factory ProfileServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<Map<String, dynamic>?> getUserById(String userId) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

          log("User getting function called");

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: '${WebUrls.kGetUserByIDUrl}/$userId',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        var userData = responseModel.data["data"]["renter"];
        log(userData.toString());

        

        if (userData is Map<String, dynamic>) {
          Map<String, dynamic> processedUserData = {
            "_id": userData["_id"],
            "email": userData["email"],
            "name": userData["name"],
            "location": userData["location"] ?? "",
            "bio": userData["bio"] ?? "",
            "profilePicture": userData["profilePicture"] ?? "",
            "drivingLicense": userData["drivingLicense"] ?? "",
            "reviews": _extractReviews(userData["reviews"] ?? []),
            "averageRating": responseModel.data["data"]["averageRating"] ?? 0,
            "totalReviews": responseModel.data["data"]["totalReviews"] ?? 0,
          };
          // log("User Data: $processedUserData");

          return processedUserData;
        } else {
          log("Error: userData is not a Map<String, dynamic>, it's a ${userData.runtimeType}");
          throw Exception('Invalid user data format');
        }
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error fetching user by ID: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> getCustomerById(String userId) async {
    try {
      final token = await _sessionManagement.getSessionToken(
          tokenKey: SessionTokenKeys.kUserTokenKey);

          log("User getting function called");

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: '${WebUrls.kGetRenterProfileUrl}/$userId',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        var userData = responseModel.data["data"]["renter"];

        

        if (userData is Map<String, dynamic>) {
          Map<String, dynamic> processedUserData = {
            "_id": userData["_id"],
            "email": userData["email"],
            "name": userData["name"],
            "location": userData["location"] ?? "",
            "bio": userData["bio"] ?? "",
            "profilePicture": userData["profilePicture"] ?? "",
            "reviews": _extractReviews(userData["reviews"] ?? []),
            "averageRating": responseModel.data["data"]["averageRating"] ?? 0,
            "totalReviews": responseModel.data["data"]["totalReviews"] ?? 0,
          };
          // log("User Data: $processedUserData");

          return processedUserData;
        } else {
          log("Error: userData is not a Map<String, dynamic>, it's a ${userData.runtimeType}");
          throw Exception('Invalid user data format');
        }
      }

      throw Exception(
          responseModel.data["message"] ?? responseModel.statusDescription);
    } catch (e) {
      log("Error fetching user by ID: $e");
      return null;
    }
  }

  List<Map<String, dynamic>> _extractReviews(List<dynamic> reviews) {
    return reviews.map((review) {
      return {
        "_id": review["_id"],
        "reviewer": {
          "_id": review["reviewer"]["_id"],
          "email": review["reviewer"]["email"],
          "phoneNumber": review["reviewer"]["phoneNumber"],
          "name": review["reviewer"]["name"],
          "profilePicture": review["reviewer"]["profilePicture"] ?? "",
          "createdAt": review["reviewer"]["createdAt"] ?? "",
        },
        "stars": review["stars"],
        "description": review["description"],
      };
    }).toList();
  }
}
