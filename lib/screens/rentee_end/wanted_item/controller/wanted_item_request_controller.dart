import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/models/wanter_item_model.dart';
import 'package:rental_app/screens/rentee_end/wanted_item/controller/wanted_item_controller.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/image_picker_service.dart';
import 'package:rental_app/web_services/rentee_services.dart';
import 'package:http/http.dart' as http;

class WantedItemRequestController extends GetxController {
  var titleController = TextEditingController();
  var locationController = TextEditingController();
  var descriptionController = TextEditingController();
  var selectedDate = Rx<DateTime?>(null);

  RxList<String> uploadedImages = <String>[].obs;
  final WantedItemController controller = Get.find();

  final ImagePicker _picker = ImagePicker();
  var isLoading = false.obs;
  final RenteeServices _service = RenteeServices();
  final ImagePickerService _pickerService = ImagePickerService();
  RxDouble latitude = 0.0.obs;
  RxDouble longitude = 0.0.obs;
  Rx<CategoryModel?> selectedCategory = Rx<CategoryModel?>(null);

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

  void onCategorySelected(CategoryModel selectedCategory) {
    this.selectedCategory.value = selectedCategory;
  }

  Future<void> changeImage() async {
    final List<XFile> pickedFiles = await _picker.pickMultiImage();

    for (var file in pickedFiles) {
      uploadedImages.add(file.path);
    }
    }

  Future<void> getLatLong(String address) async {
    String apiKey = "AIzaSyDV7Cx2IxjnWIDuUXoNB6975LT5CnDbniY";
    String url =
        "https://maps.googleapis.com/maps/api/geocode/json?address=${Uri.encodeComponent(address)}&key=$apiKey";

    try {
      final response = await http.get(Uri.parse(url));
      final data = json.decode(response.body);

      if (data["status"] == "OK") {
        latitude.value = data["results"][0]["geometry"]["location"]["lat"];
        longitude.value = data["results"][0]["geometry"]["location"]["lng"];
      } else {
        showCustomSnackbar("Error", "Invalid Address");
      }
    } catch (e) {
      showCustomSnackbar("Error", "Failed to fetch location: $e");
    }
  }

  void addWantedItem() async {
    if (titleController.text.isEmpty ||
        locationController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        selectedDate.value == null ||
        uploadedImages.isEmpty) {
      showCustomSnackbar('Error', 'Please fill in all the fields');
      return;
    } else {
      isLoading.value = true;
      List<String> firebaseImageUrls = [];

      for (String imagePath in uploadedImages) {
        String? imageUrl =
            await _pickerService.uploadImageToFirebase(imagePath);
        firebaseImageUrls.add(imageUrl!);
            }
      Map<String, dynamic> body = {
        "itemName": titleController.text.trim(),
        "description": descriptionController.text.trim(),
        "location": {"lat": latitude.value, "lng": longitude.value},
        "dateNeeded": selectedDate.value!.toIso8601String(),
        "images": firebaseImageUrls,
        "category": selectedCategory.value!.name
      };
      log('bodyy $body');
      var result = await _service.addWantedItem(body: body);

      if (result is WantedItem) {
        isLoading(false);
        Get.back();
        controller.getWantedItems();
        showCustomSnackbar("Success", "Item added successfully",
            backgroundColor: Colors.green);
        return;
      }
      isLoading(false);

      showCustomSnackbar(
        "Error",
        result.toString(),
      );
    }
  }
}
