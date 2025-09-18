import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/web_services/rentee_services.dart';

class FavouriteController extends GetxController {
  var isLoading = false.obs;
  final RenteeServices _service = RenteeServices();
  var isError = false.obs;
  var errorMessage = ''.obs;
  RxList<Product> favProducts = <Product>[].obs;

  void getFavProducts() async {
    isLoading(true);
    var result = await _service.getFavProducts();

    if (result is List<Product>) {
      isLoading(false);

      favProducts.value = result;

      return;
    }
    isLoading(false);
    isError.value = true;
    errorMessage.value = result.toString();
  }

  void toggleFav({required String id}) async {
    Product? product = favProducts.firstWhereOrNull((p) => p.id == id);

    if (product != null) {
      favProducts.removeWhere((p) => p.id == id);
    }

    var result = await _service.toggleFavProduct(id: id);

    if (result != "done") {
      if (product != null) {
        favProducts.add(product);
      }
      showCustomSnackbar('Error', result.toString());
    }
  }
}
