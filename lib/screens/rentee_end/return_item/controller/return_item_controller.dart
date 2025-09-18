import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/screens/rentee_end/booking/controller/booking_controller.dart';
import 'package:rental_app/utils/image_picker_service.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class ReturnItemController extends GetxController {
  RxList<String> liveImages = <String>[].obs;
  final ImagePicker _picker = ImagePicker();
  var isLoading = false.obs;
  final RenteeServices _service = RenteeServices();
  final ImagePickerService _pickerService = ImagePickerService();

  final BookingController controller = Get.find();

  Future<void> changeLiveImage() async {
    final List<XFile> pickedFiles = await _picker.pickMultiImage();

    for (var file in pickedFiles) {
      liveImages.add(file.path);
    }
    }

  void returnItem({required String id}) async {
    if (liveImages.isEmpty) {
      showCustomSnackbar('Error', 'Please add images');
      return;
    } else {
      print(id);
      isLoading.value = true;
      List<String> firebaseImageUrls = [];

      

      for (String imagePath in liveImages) {
        
        String? imageUrl =
            await _pickerService.uploadImageToFirebase(imagePath);
        firebaseImageUrls.add(imageUrl!);
            }
      Map<String, dynamic> body = {
        "productImageAfter": firebaseImageUrls,
        "status": "returned",
        "role": "customer"
      };

      var result = await _service.updateBooking(body: body, id: id);

      if (result == "Updated") {
        isLoading(false);
        Get.back();
        controller.getBookings();
        showCustomSnackbar('Success', 'Return request sent successfully',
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
