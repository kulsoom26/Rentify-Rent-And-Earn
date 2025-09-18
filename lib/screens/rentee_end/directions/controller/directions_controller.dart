import 'dart:async';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DirectionsController extends GetxController {
  Completer<GoogleMapController> mapController = Completer();
  Rx<LatLng?> currentLocation = Rx<LatLng?>(null);
  Rx<LatLng?> destination = Rx<LatLng?>(null);
  RxSet<Marker> markers = <Marker>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar("Location Error", "Please enable location services.");
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar("Permission Denied", "Location permission is required.");
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    currentLocation.value = LatLng(position.latitude, position.longitude);

    markers.add(
      Marker(
        markerId: const MarkerId("current"),
        position: currentLocation.value!,
        infoWindow: const InfoWindow(title: "Current Location"),
      ),
    );

    update();
  }

  Future<void> setDestination(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        destination.value = LatLng(locations.first.latitude, locations.first.longitude);

        markers.add(
          Marker(
            markerId: const MarkerId("destination"),
            position: destination.value!,
            infoWindow: const InfoWindow(title: "Destination"),
          ),
        );

        if (mapController.isCompleted) {
          final GoogleMapController controller = await mapController.future;
          controller.animateCamera(CameraUpdate.newLatLng(destination.value!));
        }

        update();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to get location: $e");
    }
  }

  void onMapCreated(GoogleMapController controller) {
    if (!mapController.isCompleted) {
      mapController.complete(controller);
    }
  }
}
