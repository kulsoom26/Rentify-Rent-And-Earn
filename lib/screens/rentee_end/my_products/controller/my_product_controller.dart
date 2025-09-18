import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class MyProductController extends GetxController {
  var isLoading = false.obs;
  final RenteeServices _service = RenteeServices();
  var isError = false.obs;
  var errorMessage = ''.obs;
  Rx<UserModel?> user = Rx<UserModel?>(null);
  final SessionManagement _sessionManagement = SessionManagement();
  RxList<ProductDetailModel> products = <ProductDetailModel>[].obs;
  RxList<ProductDetailModel> allProducts = <ProductDetailModel>[].obs;
  RxList<ProductDetailModel> filteredProducts = <ProductDetailModel>[].obs;
  RxList<String> favProducts = <String>[].obs;
  final TextEditingController searchController = TextEditingController();

  Future getProducts() async {
    isLoading(true);
    var result = await _service.getAllProducts();

    if (result is List<ProductDetailModel>) {
      allProducts.assignAll(result);
      log(allProducts.toString());
      if (user.value != null) {
        filteredProducts.value = allProducts
            .where((product) => product.creator.userId == user.value!.userId)
            .toList();
        allProducts.clear();
        allProducts.assignAll(filteredProducts);   
      } else {
        products.value = [];
        filteredProducts.value=[];
        allProducts.value=[];
      }

      log("All products list: ${allProducts.toString()}");
      log("Filtered user products list: ${products.toString()}");
      String userJson = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserModelKey,
      );

      if (userJson.isNotEmpty) {
        var user = UserModel.fromJson(jsonDecode(userJson));
        favProducts.assignAll(user.favProducts);
      }

      isLoading(false);
      return;
    }

    isLoading(false);
    isError.value = true;
    errorMessage.value = result.toString();
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredProducts.assignAll(allProducts);
    } else {
      List<ProductDetailModel> tempList = allProducts
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();

      filteredProducts.assignAll(tempList);
    }
  }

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

 void switchRole() async {
  Get.dialog(
    const Center(child: CircularProgressIndicator()),
    barrierDismissible: false,
  );
  var result = await _service.switchRole();
  Get.back();

  if (result is UserModel || result == "Already a user") {
    Get.offAllNamed(kRenterBottomBarScreenRoute, arguments: {'index': 1});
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
    await getUserData();
    await getProducts();
  }
}
