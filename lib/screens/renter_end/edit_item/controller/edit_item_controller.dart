import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/screens/renter_end/my_products/controller/my_products_controller.dart';
import 'package:rental_app/screens/renter_end/renter_home/controller/renter_home_controller.dart';
import 'package:rental_app/utils/app_images.dart';

import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../utils/image_picker_service.dart';
import '../../../../web_services/product_services.dart';

class EditItemController extends GetxController {
  final RenterProductServices _service = RenterProductServices();
  final MyProductsController controller = Get.find();
  final RenterHomeController homeController = Get.find();
  late ProductModelRenter product;
  late bool isHomePage;
  TextEditingController locationController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController rentalPriceController = TextEditingController();
  RxList<String> uploadImages = <String>[].obs;
  Rx<CategoryModel?> selectedCategory = Rx<CategoryModel?>(null);
  RxBool isLoading = false.obs;

  @override
  onInit() {
    super.onInit();
    final arguments = Get.arguments as Map<String, dynamic>;
    product = arguments['product'] as ProductModelRenter;
    isHomePage = arguments['isHomePage'] as bool;

    titleController.text = product.name;
    descController.text = product.description;
    rentalPriceController.text = product.priceTotal.toString();

    uploadImages.addAll(product.images);
    locationController.text = product.location;
    String productCategoryName = product.category;

    selectedCategory.value = categories.firstWhere(
      (category) => category.name == productCategoryName,
      orElse: () => CategoryModel(name: 'Electronics', icon: kElectronicIcon),
    );
  }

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
      if (imagePath != null) {
        String? imageUrl =
            await ImagePickerService().uploadImageToFirebase(imagePath);
        if (imageUrl != null) {
          uploadImages.add(imageUrl);
          log("Image uploaded successfully: $imageUrl");
        } else {
          log("Failed to upload image.");
        }
      } else {
        log("No image selected from the gallery.");
      }
    } catch (e) {
      log("Error picking image from gallery: $e");
    }
  }

  Future<void> pickCamera() async {
    try {
      String? imagePath = await ImagePickerService().pickImageFromCamera();
      if (imagePath != null) {
        String? imageUrl =
            await ImagePickerService().uploadImageToFirebase(imagePath);
        if (imageUrl != null) {
          uploadImages.add(imageUrl);
          log("Image uploaded successfully: $imageUrl");
        } else {
          log("Failed to upload image.");
        }
      } else {
        log("No image selected from the camera.");
      }
    } catch (e) {
      log("Error picking image from camera: $e");
    }
  }

  void removeImage(int index) {
    uploadImages.removeAt(index);
  }

  void onCategorySelected(CategoryModel selectedCategory) {
    this.selectedCategory.value = selectedCategory;
  }

  bool _validateFields() {
    if (locationController.text.isEmpty || uploadImages.isEmpty) {
      return false;
    }
    return true;
  }

  void save(String id, {bool isHomePage = false}) async {
    if (_validateFields()) {
      isLoading(true);
      var result =
          await _service.updateProduct(productId: id, updateData: {
        "name": titleController.text.trim(),
        "description": descController.text.trim(),
        "priceTotal": int.tryParse(rentalPriceController.text.trim()) ?? 0,
        "location": locationController.text.trim(),
        "category": selectedCategory.value!.name,
        "images": uploadImages,
      });

      if (result is ProductModelRenter) {
        isLoading(false);
        controller.isError.value = false;
        controller.errorMessage.value = '';
        await controller.getProducts();

        Get.close(1);
        showCustomSnackbar("Success",
            "${product.name} Updated Successfully!",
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
}
