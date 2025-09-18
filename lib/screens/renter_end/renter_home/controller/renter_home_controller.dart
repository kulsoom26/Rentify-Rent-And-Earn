import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/web_services/payment_services.dart' show PaymentServices;
import 'package:rental_app/web_services/request_services.dart';
import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../models/product_model_renter.dart';
import '../../../../models/user_model.dart';
import '../../../../web_services/booking_services.dart';
import '../../../../web_services/product_services.dart';
import '../../../../web_services/rentee_services.dart';

class RenterHomeController extends GetxController {
  RxList<ProductModelRenter> filteredProducts = <ProductModelRenter>[].obs;
  RxList<ProductModelRenter> products = <ProductModelRenter>[].obs;
  final TextEditingController searchController = TextEditingController();
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var isDeclining = false.obs;
  final RenterProductServices _service = RenterProductServices();
  final RequestProductServices _service1 = RequestProductServices();
  final BookingServices _service3 = BookingServices();
  var isError = false.obs;
  var imageUrl = "".obs;
  final RenteeServices _service2 = RenteeServices();
  final RenteeHomeController controller = Get.put(RenteeHomeController());
  RxDouble walletBalance = 0.0.obs;

  var errorMessage = ''.obs;
  var totalProduct = 0.obs;
  var totalRentOut = 0.obs;
  final PaymentServices _paymentServices = PaymentServices();

  Future<void> fetchWalletData() async {
    isLoading.value = true;
    try {
      final response = await _paymentServices.getWallet(false);

      if (response != null && response["success"] == true) {
        final rawBalance = response["balance"];
        walletBalance.value = (rawBalance is num) ? rawBalance.toDouble() : 0.0;
       
      } else {
        Get.snackbar("Error", response?["message"] ?? "Something went wrong");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch wallet data");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getProducts() async {
  
    try {
      var result = await _service.getAllProducts();

      isLoading(false);
      products.clear();
      filteredProducts.clear();
      products.assignAll(result);
      filteredProducts.assignAll(products);
      // log(filteredProducts.toString());
      totalProduct.value = products.length;
    } catch (error) {
      isLoading(false);
      isError.value = true;
      errorMessage.value = error.toString();
    }
  }

  Future<void> getRequests() async {
  
    
    try {
      var result = await _service1.getUserRequests();

      isLoading1(false);

      upcomingRequests.assignAll(result);
    } catch (error) {
      isLoading1(false);
      log(error.toString());
    }
  }

  Future<void> getBookings() async {
    try {
      var result = await _service3.getUserBookings();
      var bookings = <BookingRenterModel>[];
      bookings.assignAll(result);
      totalRentOut.value = bookings.length;
    } catch (error) {
      log(error.toString());
    }
  }

  Future<void> getProfile() async {
    var result = await _service2.getProfile();

    if (result is UserModel) {
      imageUrl.value = result.profilePic;
      print(imageUrl.value);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  @override
  void onInit() async {
    super.onInit();
    isLoading(true);
    isLoading1(true);
    await getProfile();
    await getRequests();
    await getProducts();
    await fetchWalletData();
    await getBookings();
    
  }

  Future<void> declineRequest(String requestId) async {
    try {
      RenterBookingsController cont = Get.put(RenterBookingsController());
      isDeclining(true);
      bool isDeclined = await _service1.updateRequest(
        requestId: requestId,
        status: 'rejected',
      );

      if (isDeclined) {
        upcomingRequests.clear();
        await getRequests();
        
        cont.upcomingRequests.clear();
        cont.filteredBookings1.clear();

        await cont.getRequests();
        
        isDeclining(false);
        showCustomSnackbar(
            "Request Declined", "The request has been successfully declined.",
            backgroundColor: Colors.green);
      }
    } catch (e) {
      isDeclining(false);
      log('Error declining request: $e');
      showCustomSnackbar(
        "Error",
        e.toString(),
      );
    }
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredProducts.value = products;
    } else {
      filteredProducts.value = products
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  final upcomingRequests = <RequestModelRenter>[].obs;
}
