import 'dart:developer';

import 'package:get/get.dart';
import 'package:rental_app/models/report_model.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/utils/app_colors.dart';
import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../web_services/admin_services.dart';

class HomeController extends GetxController {
  var incomingRequests = <UserModel>[].obs;
  // var listings = <ProductModel>[].obs;
  var bookings = <Booking>[].obs;
  var products = <ReportModel>[].obs;
  // var products = <ProductDetailModel>[].obs;
  var isLoading = true.obs;
  var isLoading1 = true.obs;

  final AdminServices _service = AdminServices();

  @override
  void onInit() {
    super.onInit();
    // fetchProducts();
    fetchReports();
    fetchBookings();
  }

  void fetchReports() async {
    try {
      isLoading(true);
      var result = await _service.getProductReports();
      if (result is List<ReportModel>) {
        products.assignAll(result);
        log("Products Fetched: ${products.toList().toString()}");
      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteProductByAdmin(String productId) async {
    try {
      isLoading(true);
      var response = await _service.deleteProductByAdmin(productId);
      if (response is String) {
        products.clear();
        fetchReports();
        showCustomSnackbar("Success", response, backgroundColor: kGreenColor);
      } else {
        products.clear();
        fetchReports();
        showCustomSnackbar("Success", "Product has been deleted successfully.",backgroundColor: kGreenColor);
      }
    } catch (e) {
      log("Error deleting product: $e");
      showCustomSnackbar("Error", e.toString());
    }
  }

  var updateResponse = Rxn<ReportModel>();
  var errorMessage = "".obs;

  Future<void> updateReport(String reportId, Map<String, dynamic> body) async {
    try {
      isLoading.value = true;
      final response = await _service.updateProductReport(reportId, body);

      if (response is ReportModel) {
        updateResponse.value = response;
        showCustomSnackbar("Success", "Report has been updated",
             backgroundColor: kGreenColor, );
        products.clear();
        fetchReports();
      } else {
        errorMessage.value = response.toString();
        log(errorMessage.value);
        showCustomSnackbar("Error", response.toString(),
              );
      }
    } catch (e) {
      errorMessage.value = e.toString();
      showCustomSnackbar("Error", "Something went wrong!",
          );
    } finally {
      isLoading.value = false;
    }
  }

  // void fetchProducts() async {
  //   try {
  //     isLoading(true);
  //     var result = await _service.getAllProducts();
  //     if (result is List<ProductDetailModel>) {
  //       products.assignAll(result);
  //       log("Products Fetched: ${products.toList().toString()}");
  //     } else {
  //       Get.snackbar("Error", result.toString());
  //     }
  //   } finally {
  //     isLoading(false);
  //   }
  // }

  // void approveProduct(String productId,ProductDetailModel product,String action) async {
  //   var body = {
  //     "productId" : productId,
  //     "action" : action,
  //   };
  //   try {
  //     isLoading(true);
  //     var result = await _service.updateProduct(body: body);

  //     if (result is String) {
  //       // products.remove(product);
  //       products.clear();
  //       fetchProducts();
  //       log("Products once approved: ${products.toList().toString()}");
  //       showCustomSnackbar("Success", "Product Has Been Approved Successfully",
  //           backgroundColor: Colors.green);


  //     } else {
  //       Get.snackbar("Error", result.toString());
  //     }
  //   } finally {
  //     isLoading(false);
  //   }
  // }

  void fetchBookings() async {
    try {
      isLoading1(true);
      var result = await _service.getBookings();
      if (result is List<Booking>) {
        bookings.assignAll(result);
      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading1(false);
    }
  }

  void updateUserStatus(UserModel user, String newStatus) {
    final index = incomingRequests.indexOf(user);
    if (index != -1) {
      incomingRequests[index] = user.copyWith(status: newStatus);
      incomingRequests.refresh();
    }
  }

}
