

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/user_model.dart';

import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../web_services/admin_services.dart';

class UserManagementController extends GetxController {
  final incomingRequests = <UserModel>[].obs;
  final allUsers = <UserModel>[].obs;
  final filteredUsers = <UserModel>[].obs;
  final isIncomingSelected = true.obs;
  var isLoading = true.obs;

  final AdminServices _service = AdminServices();

  @override
  void onInit() {
    super.onInit();
    fetchAllUsers();
  }

  void fetchAllUsers() async {
    try {
      isLoading(true);
      var result = await _service.getAllUser();
      if (result is List<UserModel>) {
        allUsers.assignAll(result.where((user) => user.status == "approved").toList());
        filteredUsers.assignAll(allUsers);
        // log(filteredUsers.toList().toString());

        // log("All Filtered users are--------------------$filteredUsers");
      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading(false);
    }
  }

  void suspendUser(String id,String status,UserModel user) async {
    var body = {
      "status" : status
    };
    try {
      isLoading(true);
      var result = await _service.suspendUser(id, body: body);

      if (result is UserModel) {
        filteredUsers.clear();
        allUsers.clear();
        fetchAllUsers();
        // filteredUsers.remove(user);

        showCustomSnackbar("Success", "User Suspended Successfully",
            backgroundColor: Colors.green);



      } else {
        Get.snackbar("Error", result.toString());
      }
    } finally {
      isLoading(false);
    }
  }

  void showIncomingRequests() {
    isIncomingSelected.value = true;
    filteredUsers.assignAll(incomingRequests);
  }

  void showActiveUsers() {
    isIncomingSelected.value = false;
    filteredUsers.assignAll(allUsers);
  }

  void searchUsersByName(String query) {
    if (query.isEmpty) {
      filteredUsers.assignAll(allUsers);
    } else {
      filteredUsers.assignAll(allUsers
          .where(
              (user) => user.name.toLowerCase().contains(query.toLowerCase()))
          .toList());
    }
  }

}
