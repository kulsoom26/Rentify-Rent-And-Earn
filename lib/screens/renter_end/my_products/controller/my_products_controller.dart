import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/web_services/product_services.dart';

class MyProductsController extends GetxController {
  RxList<ProductModelRenter> filteredProducts = <ProductModelRenter>[].obs;
  RxList<ProductModelRenter> allProducts = <ProductModelRenter>[].obs;
  final TextEditingController searchController = TextEditingController();
  var isLoading = false.obs;
  RxString selectedCategory = "All Products".obs;
  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 50000.0.obs;
  final RenterProductServices _service = RenterProductServices();
  var isError = false.obs;
  var errorMessage = ''.obs;
  Future<void> getProducts() async {
    isLoading(true);
    try {
      var result = await _service.getAllProducts();

      isLoading(false);
      allProducts.clear();
      filteredProducts.clear();
      if (result.isNotEmpty) {
        allProducts.assignAll(result);
        filteredProducts.assignAll(result);
      } else {
        isError.value = true;
        errorMessage.value =
            "No products found. Add your first product and start renting!";
      }
    } catch (error) {
      isLoading(false);
      isError.value = true;
      errorMessage.value = error.toString();
    }
  }

  @override
  void onInit() async {
    super.onInit();
    await getProducts();
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredProducts.assignAll(allProducts);
    } else {
      List<ProductModelRenter> tempList = allProducts
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();

      filteredProducts.assignAll(tempList);
    }
  }

  void applyFilters({
    required String category,
    required double minPrice,
    required double maxPrice,
  }) {
    selectedCategory.value = category;
    this.minPrice.value = minPrice;
    this.maxPrice.value = maxPrice;

    List<ProductModelRenter> tempList = allProducts.where((product) {
      final bool matchesCategory =
          category == "All Products" || product.category == category;
      final bool matchesPrice =
          product.priceTotal >= minPrice && product.priceTotal <= maxPrice;
      return matchesCategory && matchesPrice;
    }).toList();

    filteredProducts.assignAll(tempList);
  }

  Future<void> deleteProductById(String productId) async {
    try {
      isLoading(true);
      final success = await _service.deleteProduct(productId);
      isLoading(false);

      if (success) {
        allProducts.removeWhere((product) => product.id == productId);
        filteredProducts.removeWhere((product) => product.id == productId);

        showCustomSnackbar(
          "Success",
          "Product deleted successfully.",
          backgroundColor: Colors.green,
        );
      } else {
        showCustomSnackbar(
          "Error",
          "Failed to delete product.",
        );
      }
    } catch (e) {
      isLoading(false);
      showCustomSnackbar(
        "Error",
        "An error occurred while deleting the product: $e",
      );
    }
  }
}
