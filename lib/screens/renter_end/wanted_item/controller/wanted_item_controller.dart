import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rental_app/models/wanted_items_model.dart';
import 'package:rental_app/web_services/wanted_items_services.dart';

import '../../../../custom_widgets/custom_snackbar.dart';

class WantedItemsController extends GetxController {
  var isLoading = false.obs;
  TextEditingController searchController = TextEditingController();
  final WantedItemsServices _service = WantedItemsServices();
  final wantedProducts = <WantedItem>[].obs;
  final filteredBookings = <WantedItem>[].obs;
  RxString selectedCategory = "All Products".obs;
  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 50000.0.obs;

  Future<void> getWantedItems() async {
    isLoading(true);
    var result = await _service.getWantedItems();

    if (result is List<WantedItem>) {
      wantedProducts.value = result;

      for (var item in wantedProducts) {
        String address = await getAddressFromLatLng(
            LatLng(item.location.lat, item.location.lng));
        item.customer = address;
      }
      isLoading(false);
      return;
    }
    isLoading(false);
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  Future<String> getAddressFromLatLng(LatLng latLng) async {
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latLng.latitude, latLng.longitude);
    Placemark place = placemarks[0];
    return "${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
  }

  @override
  void onInit() async{
    super.onInit();
    await getWantedItems();
    filteredBookings.addAll(wantedProducts);
  }
  void applyFilters({
    required String category,
    required double minPrice,
    required double maxPrice,
  }) {
    selectedCategory.value = category;
    this.minPrice.value = minPrice;
    this.maxPrice.value = maxPrice;

    filteredBookings.value = wantedProducts.where((product) {
      final bool matchesCategory =
          category == "All Products" || product.category == category;
      return matchesCategory;
    }).toList();
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredBookings.value = wantedProducts;
    } else {
      filteredBookings.value = wantedProducts
          .where((booking) => booking.itemName
              .toLowerCase()
              .contains(query.toLowerCase()))
          .toList();
    }
  }
}
