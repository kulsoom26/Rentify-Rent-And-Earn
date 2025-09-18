import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';

class DashboardController extends GetxController {
  final GlobalKey<ScaffoldState> screenKey = GlobalKey<ScaffoldState>();
  final RenteeHomeController controller = Get.put(RenteeHomeController());
  RxInt currentIndex = 0.obs;
}
