import 'package:get/get.dart';
import 'package:rental_app/utils/app_images.dart';

class SearchScreenController extends GetxController {
  RxList<String> lastSearched = <String>[
    "Electronics",
    "Car",
    "Watches",
    "Men's Fashion",
    "Women's Fashion",
  ].obs;

  RxList<Map<String, dynamic>> popularSearches = <Map<String, dynamic>>[
    {"title": "Electronics", "image": kWatch},
    {"title": "Music", "image": kMusic},
    {"title": "Watches", "image": kWatch},
    {"title": "Cars", "image": kMusic},
  ].obs;

  @override
  onInit() {
    super.onInit();
    filteredLastSearched.assignAll(lastSearched);
    filteredPopularSearches.assignAll(popularSearches);
  }

  RxList<String> filteredLastSearched = <String>[].obs;
  RxList<Map<String, dynamic>> filteredPopularSearches =
      <Map<String, dynamic>>[].obs;

  void searchProperties(String query) {
    filteredLastSearched.value = lastSearched
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    filteredPopularSearches.value = popularSearches
        .where((item) => item['title']
            .toString()
            .toLowerCase()
            .contains(query.toLowerCase()))
        .toList();
  }

  void resetSearchResults() {
    filteredLastSearched.value = lastSearched;
    filteredPopularSearches.value = popularSearches;
  }
}
