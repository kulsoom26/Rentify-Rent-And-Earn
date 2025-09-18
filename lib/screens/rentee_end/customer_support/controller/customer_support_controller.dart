import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';

import '../../../../utils/image_picker_service.dart';
import '../../../../web_services/product_services.dart';

class CustomerSupportController extends GetxController {
  TextEditingController descController = TextEditingController();
  RxList<String> uploadImages = <String>[].obs;
  Rx<String?> selectedTitle = Rx<String?>(null);
  var isLoading = false.obs;

  var titles = ['Item Damage', 'Others'];

  void onTitleSelected(String value) {
    selectedTitle.value = value;
  }

  final ImagePicker _picker = ImagePicker();

  Future<void> changeImage() async {
    try {
      String? imagePath = await ImagePickerService().pickImageFromGallery();
      if (imagePath != null) {
        isLoading(true);
        String? imageUrl =
            await ImagePickerService().uploadImageToFirebase(imagePath);
        if (imageUrl != null) {
          uploadImages.add(imageUrl);
          log("Image uploaded successfully: $imageUrl");
          isLoading(false);
        } else {
          log("Failed to upload image.");
          isLoading(false);
        }
      } else {
        log("No image selected from the gallery.");
        isLoading(false);
      }
    } catch (e) {
      log("Error picking image from gallery: $e");
      isLoading(false);
    }
  }

  Future<void> pickCamera() async {
    try {
      String? imagePath = await ImagePickerService().pickImageFromCamera();
      if (imagePath != null) {
        isLoading(true);
        String? imageUrl =
            await ImagePickerService().uploadImageToFirebase(imagePath);
        if (imageUrl != null) {
          uploadImages.add(imageUrl);
          log("Image uploaded successfully: $imageUrl");
          isLoading(false);
        } else {
          log("Failed to upload image.");
          isLoading(false);
        }
      } else {
        log("No image selected from the camera.");
        isLoading(false);
      }
    } catch (e) {
      log("Error picking image from camera: $e");
      isLoading(false);
    }
  }

  void removeImage(int index) {
    uploadImages.removeAt(index);
  }

  final RenterProductServices _service = RenterProductServices();

  void submit() async {
    if (selectedTitle.value == null || descController.text.isEmpty) {
      showCustomSnackbar('Error', 'Please fill all fields');
      return;
    }
    

    final supportData = {
      "title": selectedTitle.value,
      "description": descController.text,
      "images": uploadImages
    };

    bool success = await _service.addCustomerSupport(supportData: supportData);

    if (success) {
      Get.back();
      showCustomSnackbar('Success', 'Request sent successfully',
          backgroundColor: Colors.green);
    } else {
      showCustomSnackbar('Error', 'Failed to send request. Try again.');
    }
  }
}
