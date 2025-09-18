import 'dart:developer';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/models/report_model.dart';
import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/web_urls.dart';
import '../models/user_model.dart';
import '../utils/session_management/session_token_keys.dart';

class AdminServices {
  AdminServices._();

  static final AdminServices _instance = AdminServices._();

  factory AdminServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> getAllProducts() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetAdminAllProducts,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    // log("productss==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["message"] as List)
          .map((e) => ProductDetailModel.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> updateProduct({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: WebUrls.kUpdateProduct,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log("responsee==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      // return responseModel.data['massage'];
      // return ProductDetailModel.fromJson(responseModel.data["data"]);
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getAllUser() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetAllUsers,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    log("responsee==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      // log(responseModel.data["data"].toString());
      return (responseModel.data["data"] as List)
          .map((e) => UserModel.fromJson(e))
          .toList();
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> suspendUser(String id,
      {required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: "${WebUrls.kSuspendUser}$id",
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    // log("responsee==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return UserModel.fromJson(responseModel.data["data"]);
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getBookings() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetBookings,
      requestHeader: {'Authorization': 'Baerer $token'},
    );
    // log("responsee ----------  $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["data"] as List)
          .map((e) => Booking.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> searchProducts({required String query}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: "${WebUrls.kSearchProducts}/$query",
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Baerer $token'
      },
    );
    // log("productss==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return (responseModel.data["data"] as List)
          .map((e) => ProductDetailModel.fromJson(e))
          .toList();
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getProductReports() async {
  final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey);

  ResponseModel responseModel = await _client.customRequest(
    'GET',
    url: WebUrls.kViewAllReportsUrl, 
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    },
  );

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    return (responseModel.data["data"]["reports"] as List)
        .map((e) => ReportModel.fromJson(e)) 
        .toList();
  }
  return responseModel.data["message"] ?? responseModel.statusDescription;
}

Future<dynamic> getSpecificProductReport(String reportId) async {
  final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey);

  ResponseModel responseModel = await _client.customRequest(
    'GET',
    url: "${WebUrls.kViewReportDetailsUrl}/$reportId",
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    },
  );

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    return ReportModel.fromJson(responseModel.data["report"]);
  }
  return responseModel.data["message"] ?? responseModel.statusDescription;
}

Future<dynamic> updateProductReport(String reportId, Map<String, dynamic> body) async {
  final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey);

  ResponseModel responseModel = await _client.customRequest(
    'PUT',
    url: "${WebUrls.kUpdateReportUrl}/$reportId",
    requestBody: body,
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    },
  );

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    return ReportModel.fromJson(responseModel.data["report"]);
  }
  return responseModel.data["message"] ?? responseModel.statusDescription;
}

Future<dynamic> deleteProductByAdmin(String productId) async {
  final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey);

  ResponseModel responseModel = await _client.customRequest(
    'DELETE',
    url: "${WebUrls.kDeleteProductAdminUrl}/$productId",
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    },
  );

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    return responseModel.data["message"];
  }
  return responseModel.data["message"] ?? responseModel.statusDescription;
}
}
