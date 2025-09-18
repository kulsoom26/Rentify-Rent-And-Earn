import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/general_services.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class RenteeHomeController extends GetxController {
  RxList<CategoryModel> categories = <CategoryModel>[
    CategoryModel(name: "All Products", icon: ""),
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
  var isLoggedIn = false.obs;

  RxString selectedCategory = "All Products".obs;
  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 500000.0.obs;
  RxString location = ''.obs;
  var selectedCategories = <String>["All Products"].obs; 
  RxInt currentBannerIndex = 0.obs;
  var isLoading = false.obs;
  final RenteeServices _service = RenteeServices();
  final GeneralServices _service1 = GeneralServices();
  var isError = false.obs;
  var errorMessage = ''.obs;
  Rx<UserModel?> user = Rx<UserModel?>(null);
  final SessionManagement _sessionManagement = SessionManagement();

  RxList<ProductDetailModel> products = <ProductDetailModel>[].obs;
  RxList<ProductDetailModel> allProducts = <ProductDetailModel>[].obs;
  RxList<ProductDetailModel> filteredProducts = <ProductDetailModel>[].obs;
  RxList<String> favProducts = <String>[].obs;

  @override
  void onInit() async{
    super.onInit();
    await getToken();
    if(isLoggedIn.value){
      getUserData();
    }
    
  }
  Future<void>getToken() async {
    var isToken = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
        isToken == '' ? isLoggedIn.value = false : isLoggedIn.value=true;
  }

  Future<void> getUserData() async {
    String userJson = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserModelKey,
    );

    if (userJson.isNotEmpty) {
      user.value = UserModel.fromJson(jsonDecode(userJson));
    } else {
      user.value = null;
    }
  }

  Future getProducts() async {
    isLoading(true);
    var result = await _service.getAllProducts();

    if (result is List<ProductDetailModel>) {
      products.value = result;
      allProducts.assignAll(products);
      log("All products list ${allProducts.toString()}");
      log("Products list ${products.toString()}");
      if (selectedCategory.value == "All Products") {
        filteredProducts.value = products;
      } else {
        filteredProducts.value = products
            .where((p) => p.category == selectedCategory.value)
            .toList();
      }
      String userJson = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserModelKey,
      );

      if (userJson.isNotEmpty) {
        var user = UserModel.fromJson(jsonDecode(userJson));
        favProducts.assignAll(user.favProducts);
      }
      isLoading(false);
      return;
    }
    isLoading(false);
    isError.value = true;
    errorMessage.value = result.toString();
  }

  Future getProductsGeneral() async {
    isLoading(true);
    var result = await _service1.getAllProducts();

    if (result is List<ProductDetailModel>) {
      products.value = result;
      allProducts.assignAll(products);
      log("All products list ${allProducts.toString()}");
      log("Products list ${products.toString()}");
      if (selectedCategory.value == "All Products") {
        filteredProducts.value = products;
      } else {
        filteredProducts.value = products
            .where((p) => p.category == selectedCategory.value)
            .toList();
      }
      String userJson = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserModelKey,
      );

      if (userJson.isNotEmpty) {
        var user = UserModel.fromJson(jsonDecode(userJson));
        favProducts.assignAll(user.favProducts);
      }
      isLoading(false);
      return;
    }
    isLoading(false);
    isError.value = true;
    errorMessage.value = result.toString();
  }

  void toggleFav({required String id}) async {
    if (favProducts.contains(id)) {
      favProducts.remove(id);
    } else {
      favProducts.add(id);
    }

    var result = await _service.toggleFavProduct(id: id);

    if (result != "done") {
      if (favProducts.contains(id)) {
        favProducts.remove(id);
      } else {
        favProducts.add(id);
      }

      showCustomSnackbar('Error', result.toString());
    }
  }

  filterProducts() {
    if (selectedCategory.value == "All Products") {
      filteredProducts.value = products;
    } else {
      filteredProducts.value =
          products.where((p) => p.category == selectedCategory.value).toList();
    }
  }

  void applyFilters({
  required List<String> category,
  required double minPrice,
  required double maxPrice,
  required String location,
}) {
  selectedCategories.value = category;
  this.minPrice.value = minPrice;
  this.maxPrice.value = maxPrice;
  this.location.value = location;

  // If "All Products" is selected, skip only category filtering.
  final bool isAllProductsSelected = category.contains("All Products");

  List<ProductDetailModel> tempList = allProducts.where((product) {
    // Category check
    final bool matchesCategory = isAllProductsSelected
        ? true
        : category.contains(product.category);

    // Price check
    final bool matchesPrice =
        product.priceTotal >= minPrice && product.priceTotal <= maxPrice;

    // Location check
    final bool matchesLocation = location.isEmpty
        ? true
        : product.location.toLowerCase().contains(location.toLowerCase());

    return matchesCategory && matchesPrice && matchesLocation;
  }).toList();

  filteredProducts.assignAll(tempList);
}



}
