import 'package:get/get.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:rental_app/web_services/general_services.dart';

import 'package:rental_app/web_services/rentee_services.dart';

class CategoryProductSearchController extends GetxController {
  RxList<Product> allProducts = <Product>[].obs;
  RxString searchQuery = ''.obs;
  final RenteeServices _service = RenteeServices();
  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  final SessionManagement _sessionManagement = SessionManagement();
  final GeneralServices _service1 = GeneralServices();
  Future<void>getToken() async {
    var isToken = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
        isToken == '' ? isLoggedIn.value = false : isLoggedIn.value=true;
  }
  @override
  void onInit() async{
    super.onInit();
    await getToken();
    
    
  }

  void searchProducts() async {
    isLoading(true);
    var result;
    if(isLoggedIn.value){
      result = await _service.searchProducts(query: searchQuery.value);
    }else{
      result = await _service1.searchProducts(query: searchQuery.value);
    }
     

    if (result is List<Product>) {
      isLoading(false);

      allProducts.value = result;

      return;
    }
    isLoading(false);
    //showCustomSnackbar("Error", result.toString());
  }
}
