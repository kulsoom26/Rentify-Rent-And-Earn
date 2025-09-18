import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/utils/app_strings.dart';

class PersonalDetailsController extends GetxController {
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final bioController = TextEditingController();
  RxString nameErrorMsg = "".obs,
      locationErrorMsg = "".obs,
      bioErrorMsg = "".obs;

  void submit() async {
    if (!validateName() & !validateLocation() & !validateBio()) return;
    if (nameController.text.isNotEmpty &&
        locationController.text.isNotEmpty &&
        bioController.text.isNotEmpty) {
      Get.toNamed(kVerifyIdentityScreenRoute, arguments: {
        "name": nameController.text.trim(),
        "location": locationController.text.trim(),
        "bio": bioController.text.trim(),
      });
    } else {
      showCustomSnackbar("Error", "Please fill all fields");
    }
  }

  void selectLocation() async {
    var resul = await Get.to(() => SelectLocationScreen());
    if (resul is String) {
      locationController.text = resul;
    }
    validateLocation();
  }

  bool validateName() {
    if (nameController.text.isEmpty) {
      nameErrorMsg.value = "Please enter name";
    } else {
      nameErrorMsg.value = "";
    }
    return nameErrorMsg.isEmpty;
  }

  bool validateLocation() {
    if (locationController.text.isEmpty) {
      locationErrorMsg.value = "Please select your location";
    } else {
      locationErrorMsg.value = "";
    }
    return locationErrorMsg.isEmpty;
  }

  bool validateBio() {
    if (bioController.text.isEmpty) {
      bioErrorMsg.value = "Please select your bio";
    } else {
      bioErrorMsg.value = "";
    }
    return bioErrorMsg.isEmpty;
  }

  @override
  void dispose() {
    nameController.dispose();
    locationController.dispose();
    bioController.dispose();
    super.dispose();
  }
  var isRead = false.obs;

  void prefillData() {
    final args = Get.arguments;
    if (args != null && args is Map<String, dynamic>) {
      final name = args['name'] as String?;
      if (name != null && name.isNotEmpty) {
        nameController.text = name;
        isRead.value = true;
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
    prefillData();
  }
}
