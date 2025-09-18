import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rental_app/screens/rentee_end/directions/controller/directions_controller.dart';
import 'package:rental_app/utils/app_colors.dart';

class DirectionsScreen extends GetView<DirectionsController> {
  const DirectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String address = Get.arguments as String;

    return Scaffold(
      body: Stack(
        children: [
          GetBuilder<DirectionsController>(
            init: Get.put(DirectionsController()),
            initState: (_) => Get.put(DirectionsController()).setDestination(address),
            builder: (controller) {
              if (controller.currentLocation.value == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return GoogleMap(
                onMapCreated: controller.onMapCreated,
                initialCameraPosition: CameraPosition(
                  target: controller.currentLocation.value!,
                  zoom: 14,
                ),
                markers: controller.markers,
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
              );
            },
          ),
          Positioned(
            top: 40,
            left: 20,
            child: CircleAvatar(
              backgroundColor: kPrimaryColor,
              radius: 24,
              child: IconButton(
                icon: const Icon(Icons.keyboard_arrow_left, color: kWhiteColor),
                onPressed: () => Get.back(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
