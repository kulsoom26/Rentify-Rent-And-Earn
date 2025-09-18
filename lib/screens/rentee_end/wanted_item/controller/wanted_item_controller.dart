import 'dart:convert';

import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/models/wanter_item_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class WantedItemController extends GetxController {
  var isLoading = false.obs;
  final RenteeServices _service = RenteeServices();
  final wantedProducts = <WantedItem>[].obs; // filtered list for UI
  final allProducts = <WantedItem>[].obs; // complete unfiltered list
  Rx<UserModel?> user = Rx<UserModel?>(null);
  final SessionManagement _sessionManagement = SessionManagement();
  final isMyRequestSelected = true.obs;

  void showMyRequests() {
    isMyRequestSelected.value = true;
    wantedProducts.value = allProducts
        .where((item) => item.customer == user.value?.userId)
        .toList();
  }

  void showOtherRequests() {
    isMyRequestSelected.value = false;
    wantedProducts.value = allProducts
        .where((item) => item.customer != user.value?.userId)
        .toList();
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

  @override
  void onInit() {
    super.onInit();
    getUserData().then((_) {
      getWantedItems(); // fetch items after user data is ready
    });
  }

  void getWantedItems() async {
    isLoading(true);
    var result = await _service.getWantedItems();

    if (result is List<WantedItem>) {
      allProducts.value = result;

      for (var item in allProducts) {
        String address = await getAddressFromLatLng(
            LatLng(item.location.lat, item.location.lng));
        item.updatedAt = address;
      }

      // Default filter: show only my requests
      wantedProducts.value = allProducts
          .where((item) => item.customer == user.value?.userId)
          .toList();

      isMyRequestSelected.value = true;
    } else {
      showCustomSnackbar("Error", result.toString());
    }

    isLoading(false);
  }

  Future<String> getAddressFromLatLng(LatLng latLng) async {
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latLng.latitude, latLng.longitude);
    Placemark place = placemarks[0];
    return "${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
  }
}
