import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/utils/image_picker_service.dart';
import 'package:rental_app/web_services/booking_services.dart';

import 'package:rental_app/web_services/rentee_services.dart';
import 'package:rental_app/web_services/request_services.dart';

class BookingController extends GetxController {
  final bookings = <Booking>[].obs;
  final upcomingRequests = <RequestModelRenter>[].obs;
  final filteredBookings1 = <RequestModelRenter>[].obs;
  final filteredBookings = <Booking>[].obs;
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isLoadingReview = false.obs;
  final RenteeServices _service = RenteeServices();
  final RequestProductServices _service1 = RequestProductServices();
  final isActiveSelected = false.obs;
  final isCompletedSelected = false.obs;
  final isRequestsSelected = true.obs;
  List<Booking> activeBookings = [];
  List<Booking> pastBookings = [];
  var selectedDateRange =
      Rxn<DateTimeRange>(); // Stores the selected date range
  var selectedDates = <DateTime>[].obs; // Stores all selected dates
  var isLoadingRequests = false.obs;

  void showRequestsProducts() {
    isRequestsSelected.value = true;
    isActiveSelected.value = false;
    isCompletedSelected.value = false;
    filteredBookings1.assignAll(upcomingRequests);
  }

  void showActiveProducts() {
    isActiveSelected.value = true;
    isRequestsSelected.value = false;
    isCompletedSelected.value = false;
    filteredBookings.assignAll(activeBookings);
  }

  void showPastProducts() {
    isCompletedSelected.value = true;
    isActiveSelected.value = false;
    isRequestsSelected.value = false;
    filteredBookings.assignAll(pastBookings);
  }

  void searchProductsByName(String query) {
    // final sourceList = isActiveSelected.value ? activeBookings : pastBookings;

    // if (query.isEmpty) {
    //   filteredBookings.assignAll(sourceList);
    // } else {

    // }
    final sourceList = isActiveSelected.value ? activeBookings : pastBookings;

    if (query.isEmpty) {
      isRequestsSelected.value
          ? filteredBookings1.assignAll(upcomingRequests)
          : filteredBookings.assignAll(sourceList);
    } else {
      isRequestsSelected.value
          ? filteredBookings1.assignAll(upcomingRequests
              .where((booking) => booking.productData[0]["name"]
                  .toLowerCase()
                  .contains(query.toLowerCase()))
              .toList())
          : filteredBookings.assignAll(sourceList
              .where((booking) => booking.request.product.name
                  .toLowerCase()
                  .contains(query.toLowerCase()))
              .toList());
    }
  }

  Future<void> getRequests() async {
    try {
      isLoadingRequests(true);
      var result = await _service1.getCustomerRequest();
      upcomingRequests.assignAll(result);
      filteredBookings1.assignAll(upcomingRequests);
      isLoadingRequests(false);
    } catch (error) {
      isLoadingRequests(false);
      log(error.toString());
    }
  }

  Future<bool> extendBooking({
    required String bookingId,
  }) async {
    try {
      isLoading1(true);
      var formattedDates = selectedDates
          .map((date) => DateFormat('yyyy-MM-dd').format(date))
          .toList();

      bool success = await _service1.extendBooking(
        bookingId: bookingId,
        dates: formattedDates,
      );

      isLoading1(false);

      if (success) {
        selectedDates.clear();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      isLoading1(false);
      showCustomSnackbar("Error", e.toString());
      return false;
    }
  }

  void getBookings() async {
    isLoading(true);
    var result = await _service.getBookings();

    if (result is List<Booking>) {
      isLoading(false);
      bookings.value = result;

      activeBookings =
          bookings.where((booking) => booking.status != "completed").toList();
      pastBookings =
          bookings.where((booking) => booking.status == "completed").toList();

      filteredBookings
          .assignAll(isActiveSelected.value ? activeBookings : pastBookings);

      return;
    }
    isLoading(false);
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  Future<void> addComment({required Map<String, dynamic> body}) async {
    try {
      isLoadingReview.value = true;

      await _service.addReview(reviewData: body);

      isLoadingReview(false);
      Get.close(1);
      showCustomSnackbar('Success', 'Review added successfully',
          backgroundColor: Colors.green);
    } catch (e) {
      isLoadingReview(false);
      Get.close(1);

      String errorMessage = e.toString();
      if (errorMessage.contains('Exception:')) {
        errorMessage = errorMessage.split('Exception:').last.trim();
      }

      showCustomSnackbar('Error', errorMessage);
    }
  }

  RxList<String> uploadImages = <String>[].obs;

  Future<void> changeImage() async {
    try {
      isLoading(true);
      String? imagePath = await ImagePickerService().pickImageFromGallery();
      uploadImages.add(imagePath!);
      log("Local file path added: $imagePath");
        } catch (e) {
      log("Error picking image from gallery: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> pickCamera() async {
    try {
      isLoading(true);
      String? imagePath = await ImagePickerService().pickImageFromCamera();
      uploadImages.add(imagePath!);
      log("Local file path added: $imagePath");
        } catch (e) {
      log("Error picking image from camera: $e");
    } finally {
      isLoading(false);
    }
  }

  void removeImage(int index) {
    uploadImages.removeAt(index);
  }

  final ImagePickerService _pickerService = ImagePickerService();
  final BookingServices _service2 = BookingServices();

  Future<void> startBooking(String requestId, BuildContext context,
      String status, bool isBefore, bool isDamaged, Booking booking) async {
    try {
      isLoading(true);
      List<String> firebaseImageUrls = [];

      for (String imagePath in uploadImages) {
        String? imageUrl =
            await _pickerService.uploadImageToFirebase(imagePath);
        firebaseImageUrls.add(imageUrl!);
            }
      bool isAccepted = await _service2.updateBooking(
        bookingId: requestId,
        status: status,
        role: "customer",
        productImageBeforeRentee: isBefore ? firebaseImageUrls : null,
        productImageAfterRentee: !isBefore ? firebaseImageUrls : null,
        isDamagedRentee: isDamaged ? isDamaged : false,
      );

      if (isAccepted) {
        upcomingRequests.clear();
        filteredBookings1.clear();
        filteredBookings.clear();
        activeBookings.clear();
        pastBookings.clear();
        bookings.clear();
        await getRequests();
        getBookings();

        isLoading(false);
        uploadImages.clear();
        
      }
    } catch (e) {
      isLoading(false);
      log('Error accepting request: $e');

      showCustomSnackbar("Error", e.toString());
    }
  }
}
