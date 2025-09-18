import 'dart:developer';

import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/http_request_client.dart';
import 'package:rental_app/web_services/product_services.dart';
import 'package:rental_app/web_services/profile_services.dart';
import 'package:rental_app/web_services/web_urls.dart';

import '../models/booking_model.dart';
import '../models/response_model.dart';

class BookingServices {
  BookingServices._();

  static final BookingServices _instance = BookingServices._();

  factory BookingServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();
  final ProfileServices _profileServices = ProfileServices();
  final RenterProductServices _productServices = RenterProductServices();

  Future<List<BookingRenterModel>> getUserBookings() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'GET',
      url: WebUrls.kGetBookingsUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      if (responseModel.data is Map<String, dynamic> &&
          responseModel.data.containsKey("data")) {
        var bookings = responseModel.data["data"];

        if (bookings is List) {
          List<BookingRenterModel> bookingList = [];

          for (var booking in bookings) {
            if (booking is Map<String, dynamic>) {
              try {
                List<String> parsedBookedDates = [];
                if (booking.containsKey("request") &&
                    booking["request"] is Map<String, dynamic> &&
                    booking["request"].containsKey("dates") &&
                    booking["request"]["dates"] is List) {
                  parsedBookedDates = (booking["request"]["dates"] as List)
                      .map((date) => date.toString())
                      .toList();
                }

                BookingRenterModel bookingModel = BookingRenterModel.fromJson({
                  ...booking,
                  "dates": parsedBookedDates,
                });

                var productResponse = await _productServices
                    .getProductById(booking["request"]["product"]["_id"]);
                if (productResponse != null) {
                  // log("Product Data: $productResponse");
                  bookingModel =
                      bookingModel.copyWith(productData: [productResponse]);
                }

                print(booking["customer"]["_id"]);

                if (booking.containsKey("customer") &&
                    booking["customer"] != null) {

                  var customerResponse = await _profileServices
                      .getUserById(booking["customer"]["_id"]);

                  if (customerResponse != null) {
                    bookingModel =
                        bookingModel.copyWith(customerData: [customerResponse]);
                  }
                } else {
                  log("Customer data is null for booking ID: ${booking["_id"]}");
                }

                bookingList.add(bookingModel);
              } catch (e) {
                log("Error parsing booking: $e");
              }
            } else {
              log("Invalid Booking Format: $booking");
            }
          }

          log("Final User Bookings Response: ${bookingList.toString()}");
          return bookingList;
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

  Future<bool> updateBooking({
  required String bookingId,
  required String status,
  required String role,
  String? signatureRenter,
  List<String>? productImageBeforeRentee,
  List<String>? productImageBeforeRenter,
  List<String>? productImageAfterRentee,
  List<String>? productImageAfterRenter,
  bool? isDamaged,
  bool? isDamagedRentee
}) async {
  final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey);

  Map<String, dynamic> requestBody = {
    "status": status,
    "role": role,
  };
  if (signatureRenter != null && signatureRenter.isNotEmpty) {
    requestBody["signatureRenter"] = signatureRenter;
  }

  if (isDamaged != null) {
    requestBody["isProductDamaged"] = isDamaged;
  }

  if (isDamagedRentee != null) {
    requestBody["isProductDamagedByRentee"] = isDamagedRentee;
  }

  if (productImageBeforeRentee != null && productImageBeforeRentee.isNotEmpty) {
    requestBody["productImageBeforeByRentee"] = productImageBeforeRentee;
  }
  if (productImageBeforeRenter != null && productImageBeforeRenter.isNotEmpty) {
    requestBody["productImageBeforeByRenter"] = productImageBeforeRenter;
  }
  if (productImageAfterRentee != null && productImageAfterRentee.isNotEmpty) {
    requestBody["productImageAfterByRentee"] = productImageAfterRentee;
  }
  if (productImageAfterRenter != null && productImageAfterRenter.isNotEmpty) {
    requestBody["productImageAfterByRenter"] = productImageAfterRenter;
  }
  String url = role == "renter"? "${WebUrls.kRenterUpdateBookingUrl}/$bookingId" : "${WebUrls.kUpdateBookingUrl}/$bookingId";

  ResponseModel responseModel = await _client.customRequest(
    'PATCH',
    url: url,
    requestHeader: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    requestBody: requestBody,
  );

  if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
    log("Booking updated successfully: ${responseModel.data}");
    return true;
  } else {
    log("Error updating booking: ${responseModel.statusDescription}");
    throw Exception(
        responseModel.data["message"] ?? responseModel.statusDescription);
  }
}


  Future<void> addReview({required Map<String, dynamic> reviewData}) async {
  try {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kAddReviewRenterUrl, 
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


}
