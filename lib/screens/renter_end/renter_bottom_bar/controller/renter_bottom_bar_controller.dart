import 'package:get/get.dart';

class RenterBottomBarController extends GetxController {
  var currentIndex = 0.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null && args['index'] != null) {
      currentIndex.value = args['index'];
    }
  }
}
