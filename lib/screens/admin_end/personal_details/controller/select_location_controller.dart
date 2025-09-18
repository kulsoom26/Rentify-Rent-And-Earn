import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rental_app/web_services/location_service.dart';

class SelectLocationController extends GetxController {
  final LocationService _service = LocationService();
  final TextEditingController searchController = TextEditingController();
  final List<String> suggestionList = <String>[];
  late GoogleMapController mapController;
  Rx<LatLng> currentLocation = Rx<LatLng>(const LatLng(31.5204, 74.3587));
  Rx<LatLng> selectedLocation = Rx<LatLng>(const LatLng(31.5204, 74.3587));
  RxBool isLoading = false.obs,
      isSearchLocation = false.obs,
      showSuggestionList = false.obs;
  RxString selectedLoc = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    isLoading.value = true;
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLoading.value = false;
      Get.snackbar('Error', 'Location services are disabled.');
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLoading.value = false;
        Get.snackbar('Error', 'Location permissions are denied.');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      isLoading.value = false;
      Get.snackbar('Error', 'Location permissions are permanently denied.');
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      currentLocation.value = LatLng(position.latitude, position.longitude);
      selectedLocation.value = LatLng(position.latitude, position.longitude);

      final address = await getAddressFromLatLng(selectedLocation.value);
      selectedLoc.value = address;
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch current location: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void selectLocation(LatLng location) {
    selectedLocation.value = location;
  }

  Future<String> getAddressFromLatLng(LatLng latLng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      ).timeout(const Duration(seconds: 10)); 

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return "${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
      } else {
        return "Address not found";
      }
    } on TimeoutException {
      return "Reverse geocoding timed out. Please try again.";
    } on PlatformException catch (e) {
      return "Failed to fetch address: ${e.message}";
    } catch (e) {
      return "Unexpected error: $e";
    }
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  void fetchSuggestions(String query) async {
    showSuggestionList.value = true;
    suggestionList.clear();
    isSearchLocation.value = true;
    try {
      var result = await _service.fetchSuggestions(query);
      if (result is List<String>) {
        suggestionList.addAll(result);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch suggestions: $e');
    } finally {
      isSearchLocation.value = false;
    }
  }

  Future<void> updateLocationFromSuggestion(String suggestion) async {
    try {
      var result = await _service.updateLocationFromSuggestion(suggestion);
      if (result is LatLng) {
        updateLocation(result);
        mapController.animateCamera(CameraUpdate.newLatLng(result));
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to update location: $e');
    }
  }

  void onSetLocation(String selectedText) async {
    searchController.text = selectedText;
    showSuggestionList.value = false;
    await updateLocationFromSuggestion(selectedText);
    String address = await getAddressFromLatLng(selectedLocation.value);
    setLocation(address, setController: false);
  }

  void updateLocation(LatLng newLocation) {
    selectedLocation.value = newLocation;
    currentLocation.value = newLocation;
  }

  void setLocation(String location, {bool setController = true}) {
    if (setController) {
      searchController.text = location;
    }
    selectedLoc.value = location;
  }
  

  void removeFocus(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    searchController.dispose();
    mapController.dispose();
    suggestionList.clear();
    super.dispose();
  }
}
