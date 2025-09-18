import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/screens/renter_end/my_products/controller/my_products_controller.dart';
import 'package:rental_app/screens/renter_end/renter_home/controller/renter_home_controller.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/image_picker_service.dart';

import '../../../../web_services/product_services.dart';

class AddNewItemController extends GetxController {
  final MyProductsController controller = Get.find();
  final RenterHomeController cont = Get.find();
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController rentalPriceController = TextEditingController();
  TextEditingController depositPriceController = TextEditingController();
  TextEditingController marketValuePriceController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  RxList<DateTime> selectedDates = <DateTime>[].obs;
  RxList<String> uploadImages = <String>[].obs;
  Rx<CategoryModel?> selectedCategory = Rx<CategoryModel?>(null);
  RxString selectedOption = 'No'.obs;

  RxList<CategoryModel> categories = <CategoryModel>[
    CategoryModel(name: "Electronics", icon: kElectronicIcon),
    CategoryModel(name: "Women's Fashion", icon: kWomenIcon),
    CategoryModel(name: "Men's Fashion", icon: kMenIcon),
    CategoryModel(name: "Watches", icon: kWatchIcon),
    CategoryModel(name: "Recreational Vehicles", icon: ""),
    CategoryModel(name: "Outdoor Gear", icon: ""),
    CategoryModel(name: "Tools", icon: ""),
    CategoryModel(name: "Party & Wedding Equipment", icon: ''),
    CategoryModel(name: "Clothing", icon: kWomenIcon),
    CategoryModel(name: "Home & Kitchen", icon: ""),
    CategoryModel(name: "Toys & Games", icon: ""),
    CategoryModel(name: "Lawn & Garden", icon: ""),
    CategoryModel(name: "Sporting Equipment", icon: ''),
    CategoryModel(name: "DVDs & Video Games", icon: ''),
    CategoryModel(name: "Business Equipment", icon: ""),
    CategoryModel(name: "Venues", icon: ''),
    CategoryModel(name: "Miscellaneous", icon: ''),
  ].obs;

  Future<void> changeImage() async {
    try {
      String? imagePath = await ImagePickerService().pickImageFromGallery();
      isLoading(true);
      String? imageUrl =
          await ImagePickerService().uploadImageToFirebase(imagePath!);
      if (imageUrl != null) {
        uploadImages.add(imageUrl);
        log("Image uploaded successfully: $imageUrl");
        isLoading(false);
      } else {
        log("Failed to upload image.");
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
      isLoading(true);
      String? imageUrl =
          await ImagePickerService().uploadImageToFirebase(imagePath!);
      if (imageUrl != null) {
        uploadImages.add(imageUrl);
        log("Image uploaded successfully: $imageUrl");
        isLoading(false);
      } else {
        log("Failed to upload image.");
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

  void onCategorySelected(CategoryModel selectedCategory) {
    this.selectedCategory.value = selectedCategory;
  }

  void onSelectionChanged(String selectedValue) {
    selectedOption.value = selectedValue;
  }

  var isLoading = false.obs;
  void setItemData(Map<String, dynamic> data) {
    titleController.text = data["name"] ?? "";
    descController.text = data["description"] ?? "";
    locationController.text = data["location"] ?? "";
    if (data["images"] != null && data["images"] is List) {
      uploadImages.assignAll(List<String>.from(data["images"]));
    } else {
      uploadImages.clear();
    }
    if (data["category"] != null) {
      var category = categories.firstWhereOrNull(
          (cat) => cat.name.toLowerCase() == data["category"].toLowerCase());
      if (category != null) {
        selectedCategory.value = category;
      }
    }
  }

  final RenterProductServices _service = RenterProductServices();
  void addProduct() async {
    if (_validateFields()) {
      isLoading(true);
      var result = await _service.addProduct(body: {
        "name": titleController.text.trim(),
        "description": descController.text.trim(),
        "priceTotal": int.tryParse(rentalPriceController.text.trim()) ?? 0,
        "priceDeposit": int.tryParse(depositPriceController.text.trim()) ?? 0,
        "location": locationController.text.trim(),
        "category": selectedCategory.value!.name,
        "phoneNumberVisibility": selectedOption.value == "No" ? false : true,
        // "marketValue":
        //     int.tryParse(marketValuePriceController.text.trim()) ?? 0,
        "images": uploadImages,
      });

      if (result is ProductModelRenter) {
        isLoading(false);
        controller.isError.value = false;
        controller.errorMessage.value = '';
        await controller.getProducts();
        await cont.getProducts();
        _clearFields();
        Get.close(1);
        showCustomSnackbar("Success",
            "Item Added Successfully!",
            backgroundColor: Colors.green);
        return;
      }
      isLoading(false);
      showCustomSnackbar(
        "Error",
        result.toString(),
      );
    } else {
      isLoading(false);
      showCustomSnackbar('Error', 'Please fill all fields.');
    }
  }

  bool _validateFields() {
    if (titleController.text.isEmpty ||
        descController.text.isEmpty ||
        rentalPriceController.text.isEmpty ||
        depositPriceController.text.isEmpty ||
        locationController.text.isEmpty ||
        selectedCategory.value == null ||
        uploadImages.isEmpty) {
      return false;
    }
    return true;
  }

  void _clearFields() {
    titleController.clear();
    descController.clear();
    rentalPriceController.clear();
    depositPriceController.clear();
    marketValuePriceController.clear();
    locationController.clear();
    selectedDates.clear();
    uploadImages.clear();
    selectedCategory.value = null;
    selectedOption.value = 'No';
  }
}
