import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/image_picker_service.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class VerifyIdentityController extends GetxController {
  final RenteeServices _service = RenteeServices();
  var isUpdatingProfile = false.obs;
  final ImagePicker _picker = ImagePicker();

  final ImagePickerService _pickerService = ImagePickerService();
  late Map<String, dynamic> arguments;

  var drivingLicenseImage = Rxn<File>();
  var livePictureImage = Rxn<File>();

  Future<void> pickImage(ImageSource source, bool isDrivingLicense) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      if (isDrivingLicense) {
        drivingLicenseImage.value = File(pickedFile.path);
      } else {
        livePictureImage.value = File(pickedFile.path);
      }
    }
  }

  void updateProfile() async {
    if (drivingLicenseImage.value == null || livePictureImage.value == null) {
      showCustomSnackbar('Error', 'Please upload both images.');
      return;
    } else {
      isUpdatingProfile(true);
      String url = livePictureImage.value!.path;
      String url1 = drivingLicenseImage.value!.path;

      if (livePictureImage.value!.path.isNotEmpty && drivingLicenseImage.value!.path.isNotEmpty) {
        var result = await _pickerService
            .uploadImageToFirebase(livePictureImage.value!.path);
        var result1 = await _pickerService
            .uploadImageToFirebase(drivingLicenseImage.value!.path);

        if (result is String && result1 is String) {
          url = result;
          url1 = result1;
        } else {
          isUpdatingProfile(false);
          showCustomSnackbar("Error", "Failed to upload image.");
          return;
        }
      }

      var result = await _service.updateProfile(body: {
        "name": arguments['name'],
        "location": arguments['location'],
        "bio": arguments['bio'],
        "profilePicture": url,
        "drivingLicense": url1
      });

      if (result is UserModel) {
        isUpdatingProfile(false);

        Get.offAllNamed(kRenteeBottomBarScreenRoute);
        showCustomSnackbar('Success', "Registered Successfully",
            backgroundColor: Colors.green);
        return;
      }

      isUpdatingProfile(false);
      showCustomSnackbar("Error", result.toString());
    }
  }
}
