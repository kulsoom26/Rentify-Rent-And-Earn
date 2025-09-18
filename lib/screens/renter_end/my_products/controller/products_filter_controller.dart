import 'package:get/get.dart';
import 'package:rental_app/screens/renter_end/my_products/controller/my_products_controller.dart';
import 'package:rental_app/screens/renter_end/wanted_item/controller/wanted_item_controller.dart';

class ProductsFilterController extends GetxController {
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

  RxString selectedCategory = "All Products".obs;
  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 50000.0.obs;

  void applyFilters({bool isWantedScreen = false}) {
    if (isWantedScreen) {
      final WantedItemsController wantedController = Get.find();
      wantedController.applyFilters(
        category: selectedCategory.value,
        minPrice: minPrice.value,
        maxPrice: maxPrice.value,
      );
    } else {
      final MyProductsController productsController = Get.find();
      productsController.applyFilters(
        category: selectedCategory.value,
        minPrice: minPrice.value,
        maxPrice: maxPrice.value,
      );
    }
    Get.back();
  }

  void clearFilters() {
    selectedCategory.value = "All Products";
    minPrice.value = 0.0;
    maxPrice.value = 50000.0;
  }
}
