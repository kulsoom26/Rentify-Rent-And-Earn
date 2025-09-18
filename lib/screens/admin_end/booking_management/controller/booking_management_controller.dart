import 'package:get/get.dart';
import 'package:rental_app/models/booking_model.dart';

import '../../../../web_services/admin_services.dart';

class BookingManagementController extends GetxController {
  // final completedBookings = <BookingModel>[].obs;
  // final activeBookings = <BookingModel>[].obs;
  final filteredBookings = <Booking>[].obs;
  final allBookings = <Booking>[].obs;
  var isLoading = true.obs;
  final AdminServices _service = AdminServices();

  final isCompletedSelected = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
  }

  void fetchBookings() async {
    try {
      isLoading(true);
      var result = await _service.getBookings();
      if (result is List<Booking>) {
        allBookings.assignAll(result);
        if (isCompletedSelected.value) {
          showcompletedBookings();
        } else {
          showactiveBookings();
        }
        // filteredBookings.assignAll(allBookings);
      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading(false);
    }
  }

  void showcompletedBookings() {
    isCompletedSelected.value = true;
    filteredBookings.clear();
    filteredBookings.assignAll(
        allBookings.where((booking) => booking.status == "completed").toList());
  }

  void showactiveBookings() {
    isCompletedSelected.value = false;
    filteredBookings.clear();
    filteredBookings.assignAll(
        allBookings.where((booking) => booking.status == "ready").toList());
  }

  void searchBookingByName(String query) {
    if (query.isEmpty) {
      isCompletedSelected.value
          ? showcompletedBookings()
          : showactiveBookings();
      return;
    }

    filteredBookings.assignAll(
      allBookings
          .where((booking) =>
              booking.status ==
                  (isCompletedSelected.value ? "completed" : "ready") &&
              booking.request.product.name
                  .toLowerCase()
                  .contains(query.toLowerCase()))
          .toList(),
    );
  }
}
