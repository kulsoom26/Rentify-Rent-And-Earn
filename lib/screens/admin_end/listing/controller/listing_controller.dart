
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/screens/admin_end/home/controller/home_controller.dart';

import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../web_services/admin_services.dart';

class ListingController extends GetxController {
  var products = <ProductDetailModel>[].obs;
  var isLoading = true.obs;
  var isLoading1 = true.obs;
  final AdminServices _service = AdminServices();
  RxString searchQuery = ''.obs;
  final filteredProducts = <ProductDetailModel>[].obs;

  final isPendingSelected = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void approveProduct(String productId,ProductDetailModel product,String action) async {
    var body = {
      "productId" : productId,
      "action" : action,
    };
    try {
      isLoading(true);
      var result = await _service.updateProduct(body: body);
      HomeController cont = Get.put(HomeController());

      if (result is String) {
        filteredProducts.clear();
        products.clear();
        fetchProducts();
        cont.products.clear();
        // cont.fetchProducts();

        showCustomSnackbar("Success", "Product Has Been Approved Successfully",
            backgroundColor: Colors.green);


      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading(false);
    }
  }

  void showPendingProducts() {
    isPendingSelected.value = true;
    filteredProducts.assignAll(products.where((product) => product.status == "pending").toList());
  }

  void showActiveProducts() {
    isPendingSelected.value = false;
    filteredProducts.assignAll(products.where((product) => product.status == "approved").toList());
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      var result = await _service.getAllProducts();
      if (result is List<ProductDetailModel>) {
        products.assignAll(result);
        filterProducts();
      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading(false);
    }
  }

  void filterProducts() {
    if (isPendingSelected.value) {
      filteredProducts.assignAll(products.where((p) => p.status == 'pending'));
    } else {
      filteredProducts.assignAll(products);
    }
  }

  void searchProducts() {
  if (searchQuery.value.isEmpty) {
    filterProducts(); 
    return;
  }

  filteredProducts.assignAll(
    products
        .where((product) =>
            product.status == (isPendingSelected.value ? "pending" : "approved") &&
            product.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList(),
  );
}

}
