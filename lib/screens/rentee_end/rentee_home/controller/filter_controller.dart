import 'package:get/get.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';

class FilterController extends GetxController {
  final RenteeHomeController controller = Get.find();

  RxList<String> categories = <String>[
    "All Products",
    "Women's Fashion",
    "Men's Fashion",
    "Watches",
    "Recreational Vehicles",
    "Outdoor Gear",
    "Electronics",
    "Tools",
    "Party & Wedding Equipment",
    "Clothing",
    "Home & Kitchen",
    "Toys & Games",
    "Lawn & Garden",
    "Sporting Equipment",
    "DVDs & Video games",
    "Business Equipment",
    "Venues",
    "Miscellaneous",
  ].obs;

  var selectedCategory = <String>["All Products"].obs;
  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 500000.0.obs;
  RxBool isAvailable = false.obs;
  RxString location = "".obs;

  var isLoading = false.obs;
  void applyFilters({bool isWantedScreen = false}) {
    final RenteeHomeController productsController = Get.put(RenteeHomeController());
    productsController.applyFilters(
        category: selectedCategory,
        minPrice: minPrice.value,
        maxPrice: maxPrice.value,
        location: location.value);

    Get.back();
  }
  void clearFilters() {
    selectedCategory.value = ["All Products"];
    minPrice.value = 0.0;
    maxPrice.value = 500000.0;
    location.value = "";
  }
}
