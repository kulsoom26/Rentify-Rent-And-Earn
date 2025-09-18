import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/models/renter_model.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/screens/rentee_end/booking/controller/booking_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/general_services.dart';
import 'package:rental_app/web_services/product_services.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class ProductDetailController extends GetxController {
  Future<String> approximateAddressFromString(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);

      if (locations.isEmpty) {
        return "Location not found";
      }

      double lat = locations.first.latitude;
      double lng = locations.first.longitude;

      lat = double.parse(lat.toStringAsFixed(2));
      lng = double.parse(lng.toStringAsFixed(2));

      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);

      if (placemarks.isEmpty) {
        return "Location not found";
      }

      Placemark place = placemarks.first;

      String city = place.locality ?? "";
      String country = place.country ?? "";

      if (city.isEmpty && country.isEmpty) {
        return "Location not found";
      }
      return "$city, $country";
    } catch (e) {
      return "Error: $e";
    }
  }

  RxBool isAgree = false.obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = ''.obs;
  var isLoadingRenter = false.obs;
  var isErrorRenter = false.obs;
  var errorMessageRenter = ''.obs;
  var isLoadingRequest = false.obs;
  final RenteeServices _service = RenteeServices();
  final RenterProductServices _service2 = RenterProductServices();
  final GeneralServices _service1 = GeneralServices();
  var productId = "".obs;
  var product = ProductDetailModel.empty().obs;
  var topProducts = <Product>[].obs;
  var renter = Renter.empty().obs;
  RxList<DateTime> unavailableDates = <DateTime>[].obs;
  var selectedDateRange =
      Rxn<DateTimeRange>(); // Stores the selected date range
  var selectedDates = <DateTime>[].obs; // Stores all selected dates
  Rx<UserModel?> user = Rx<UserModel?>(null);
  final TextEditingController signController = TextEditingController();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<void> getUserData() async {
    String userJson = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserModelKey,
    );

    if (userJson.isNotEmpty) {
      user.value = UserModel.fromJson(jsonDecode(userJson));
      // print(user.value);
    } else {
      user.value = null;
    }
  }

  void addRequest() async {
    isLoadingRequest(true);
    var formattedDates = selectedDates
        .map((date) => DateFormat('yyyy-MM-dd').format(date))
        .toList();

    var result = await _service.addRequest(body: {
      "product": product.value.id,
      "dates": formattedDates,
      "signatureCustomer": signController.text.trim()
    });

    if (result == "Added") {
      isLoadingRequest(false);
      selectedDates.value = [];
      signController.clear();
      Get.offAllNamed(kRenteeBottomBarScreenRoute);
      showCustomSnackbar("Success", "Request sent successfully",
          backgroundColor: Colors.green);
      BookingController cont = Get.put(BookingController());
      cont.upcomingRequests.clear();
      await cont.getRequests();
      return;
    }
    isLoadingRequest(false);
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  Future<void> getProductDetail() async {
    isLoading(true);
    var result = await _service.viewProductDetail(id: productId.value);

    if (result is ProductDetailResponse) {
      product.value = result.productDetail;
      print(product.value);
      topProducts.value = result.topProducts;
      if (product.value.bookedDates.isNotEmpty) {
        unavailableDates.value = product.value.bookedDates
            .map((dateString) =>
                DateTime.tryParse(dateString) ??
                DateTime(2000)) // Handle parsing errors
            .where((date) => date.year != 2000) // Filter out invalid dates
            .toList();
      } else {
        unavailableDates.clear();
      }

      isLoading(false);
      return;
    }
    isLoading(false);
    isError.value = true;
    errorMessage.value = result.toString();
  }
  Future<void> getProductDetailGeneral() async {
    isLoading(true);
    var result = await _service1.viewProductDetail(id: productId.value);

    if (result is ProductDetailResponse) {
      product.value = result.productDetail;
      print(product.value);
      topProducts.value = result.topProducts;
      if (product.value.bookedDates.isNotEmpty) {
        unavailableDates.value = product.value.bookedDates
            .map((dateString) =>
                DateTime.tryParse(dateString) ??
                DateTime(2000)) // Handle parsing errors
            .where((date) => date.year != 2000) // Filter out invalid dates
            .toList();
      } else {
        unavailableDates.clear();
      }

      isLoading(false);
      return;
    }
    isLoading(false);
    isError.value = true;
    errorMessage.value = result.toString();
  }

  var isLoggedIn = false.obs;
  Future<void>getToken() async {
    var isToken = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
        isToken == '' ? isLoggedIn.value = false : isLoggedIn.value=true;
  }


  void getRenterDetails({required String id}) async {
    isLoadingRenter(true);
    var result = await _service.getRenterProfile(id: id);

    if (result is Renter) {
      renter.value = result;
      isLoadingRenter(false);
      return;
    }
    isLoadingRenter(false);
    isErrorRenter.value = true;
    errorMessageRenter.value = result.toString();
  }

  RxString buttonText = "Check Availability".obs;

  String formatDates() {
    if (selectedDates.isEmpty) return "Select Dates";
    return selectedDates
        .map((date) => DateFormat('MMM dd').format(date))
        .join(", ");
  }

  Future<void> submitReport({
    required String productId,
    required String reason,
    required String detail,
  }) async {
    bool success = await _service2.reportProduct(productId: productId, reason: reason, detail: detail);
    
    if (success) {
      showCustomSnackbar("Success", "Report submitted successfully.", backgroundColor: kGreenColor);
    } else {
      showCustomSnackbar("Error", "Failed to submit report. Try again later.");
    }
  }
}
