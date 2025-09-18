import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/image_picker_service.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/auth_service.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class RenteeProfileController extends GetxController {
  final RenteeServices _service = RenteeServices();
  var isEditMode = false.obs;
  var nameController = TextEditingController();
  var locationController = TextEditingController();
  var bioController = TextEditingController();
  var isLoadingProfile = false.obs;
  var isUpdatingProfile = false.obs;
  var imageUrl = "".obs;
  var imageUrl1 = "".obs;
  final ImagePicker _picker = ImagePicker();
  final SessionManagement _sessionManagement = SessionManagement();
  final ImagePickerService _pickerService = ImagePickerService();
  Rx<UserModel?> user = Rx<UserModel?>(null);
  RenteeHomeController cont = Get.put(RenteeHomeController());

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

  void getProfile() async {
    isLoadingProfile(true);
    var result = await _service.getProfile();

    if (result is UserModel) {
      isLoadingProfile(false);

      nameController.text = result.name;
      locationController.text = result.location;
      bioController.text = result.bio;
      imageUrl.value = result.profilePic;
      imageUrl1.value = result.drivingLicense;
      return;
    }
    isLoadingProfile(false);
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  void updateProfile() async {
    isUpdatingProfile(true);
    String url = imageUrl.value;
    String url1 = imageUrl1.value;

    if (imageUrl.value.isNotEmpty && !imageUrl.value.startsWith('http')) {
      var result = await _pickerService.uploadImageToFirebase(imageUrl.value);

      if (result is String) {
        url = result;
      } else {
        isUpdatingProfile(false);
        showCustomSnackbar("Error", "Failed to upload image.");
        return;
      }
    }
    if (imageUrl1.value.isNotEmpty && !imageUrl1.value.startsWith('http')) {
      var result2 = await _pickerService.uploadImageToFirebase(imageUrl1.value);
      if (result2 is String) {
        url1 = result2;
      } else {
        isUpdatingProfile(false);
        showCustomSnackbar("Error", "Failed to upload image.");
        return;
      }
    }

    var result = await _service.updateProfile(body: {
      "name": nameController.text.trim(),
      "location": locationController.text.trim(),
      "bio": bioController.text.trim(),
      "profilePicture": url,
      "drivingLicense": url1
    });

    if (result is UserModel) {
      await cont.getUserData();
      isUpdatingProfile(false);
      user.value = result;

      Get.back();
      showCustomSnackbar("Success", "Profile updated successfully",
          backgroundColor: Colors.green);
      return;
    }

    isUpdatingProfile(false);
    showCustomSnackbar("Error", result.toString());
  }

  void switchRole() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.switchRole();
    Get.back();
    if (result is UserModel || result == "Already a user") {
      Get.offAllNamed(kRenterBottomBarScreenRoute);
      return;
    }

    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  Future<void> changeImage1() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      imageUrl1.value = pickedFile.path;
    }
  }

  Future<void> changeImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      imageUrl.value = pickedFile.path;
    }
  }

  Future<void> deleteAccount() async {
  String response = await AuthService().deleteAccount();
  log(response);
  Get.offAllNamed(kOnBoardingScreenRoute);
}
}
