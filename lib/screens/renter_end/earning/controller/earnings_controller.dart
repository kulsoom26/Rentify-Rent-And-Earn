import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/screens/renter_end/renter_home/controller/renter_home_controller.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import '../../../../web_services/payment_services.dart';
import '../payment_intent.dart';

class EarningsController extends GetxController {

  final PaymentServices _paymentServices = PaymentServices();
  RxDouble walletBalance = 0.0.obs;
  RxList<Map<String, dynamic>> walletHistory = <Map<String, dynamic>>[].obs;
  RxBool isLoading = false.obs;
  RenterHomeController cont = Get.put(RenterHomeController());


  @override
  void onInit() async{
    super.onInit();
    await fetchWalletData();
    await getUserData();
  }

  final SessionManagement _sessionManagement = SessionManagement();
  Rx<UserModel?> user = Rx<UserModel?>(null);
  Future<void> getUserData() async {
    String userJson = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserModelKey,
    );

    if (userJson.isNotEmpty) {
      user.value = UserModel.fromJson(jsonDecode(userJson));
    } else {
      user.value = null;
    }
  }

  Future<void> fetchWalletData() async {
    isLoading.value = true;
    try {
      final response = await _paymentServices.getWallet(false);

      if (response != null && response["success"] == true) {
        final rawBalance = response["balance"];
        walletBalance.value = (rawBalance is num) ? rawBalance.toDouble() : 0.0;
        final List<dynamic> historyList = response["history"] ?? [];
        walletHistory.assignAll(List<Map<String, dynamic>>.from(historyList));
      } else {
        Get.snackbar("Error", response?["message"] ?? "Something went wrong");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch wallet data");
    } finally {
      isLoading.value = false;
    }
  }

  
  TextEditingController amount = TextEditingController();
  RxString amountVal = '0'.obs;

  Future<void> handleTopUp() async {
    if (amountVal.value.isEmpty || double.tryParse(amountVal.value) == null) {
      Get.snackbar("Error", "Please enter a valid amount");
      return;
    }

    isLoading.value = true;
    double amountToTopUp = double.parse(amountVal.value);

    try {
      final response =
          await _paymentServices.topUpWallet(amount: amountToTopUp, isCustomer:false);

      if (response != null && response["success"] == true) {
        await payWithStripe(response);
        amount.clear();
        amountVal.value = '0';
        fetchWalletData();
        cont.fetchWalletData();
        Get.back();
      } else {
        Get.snackbar("Error", response?["message"] ?? "Something went wrong");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to top-up");
    } finally {
      isLoading.value = false;
    }
  }
}
