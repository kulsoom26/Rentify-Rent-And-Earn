import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/web_services/auth_service.dart';

import '../../../custom_widgets/custom_snackbar.dart';

class ForgotPasswordController extends GetxController with GetTickerProviderStateMixin {
  final AuthService _service = AuthService();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmNewPasswordController = TextEditingController();
   RxBool isShow = true.obs;
   RxBool isShow1 = true.obs;
  late final TabController tabController;
  RxString emailErrorMsg = ''.obs,
      newPasswordErrorMsg = ''.obs,
      otpErrorMsg = ''.obs,
      confirmPasswordErrorMsg = ''.obs,
      screenTitle = "Forgot Password".obs;

  bool validateEmail() {
    if(emailController.text.isEmpty) {
      emailErrorMsg.value = "Please enter email address";
    } else if(!GetUtils.isEmail(emailController.text)) {
      emailErrorMsg.value = "Please enter valid email address";
    } else {
      emailErrorMsg.value = "";
    }
    return emailErrorMsg.isEmpty;
  }

  bool validatePassword() {
    if(newPasswordController.text.isEmpty) {
      newPasswordErrorMsg.value = "Please enter valid password";
    } else if(newPasswordController.text.length<8) {
      newPasswordErrorMsg.value = "Password should be at least 8 characters";
    } else {
      newPasswordErrorMsg.value = "";
    }
    return newPasswordErrorMsg.isEmpty;
  }

  bool validateConfirmPassword() {
    if(confirmNewPasswordController.text.isEmpty) {
      confirmPasswordErrorMsg.value= "Please enter valid password";
    } else if(confirmNewPasswordController.text != newPasswordController.text) {
      confirmPasswordErrorMsg.value= "Password not matched";
    } else {
      confirmPasswordErrorMsg.value= "";
    }
    return confirmPasswordErrorMsg.isEmpty;
  }

  bool validateOtp() {
    if(otpController.text.isEmpty) {
      otpErrorMsg.value ="Please enter a valid otp";
    } else if(otpController.text.length<4) {
      otpErrorMsg.value ="Please enter a valid otp";
    } else {
      otpErrorMsg.value ="";
    }
    return otpErrorMsg.isEmpty;
  }

  void onForgotButton() async {
    if(!validateEmail()) {
      return;
    }
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.forgotPassword(
      email: emailController.text.trim(),
    );
    Get.back();
    if(result is bool) {
      changeTabView(index: 1);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  void onOtpSubmit() async {
    if(!validateOtp()) {
      return;
    }
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.verifyOTP(
      email: emailController.text.trim(),
      otp: otpController.text,
    );
    Get.back();
    if(result is bool) {
      changeTabView(index: 2);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  void onConfirmPassword() async {
    if(!validatePassword() & !validateConfirmPassword()) return;
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.createNewPassword(
      email: emailController.text.trim(),
      newPassword: newPasswordController.text
    );
    Get.back();
    if(result is bool) {
      showCustomSnackbar(
        "Success",
        "Password change successful",
        backgroundColor: kGreenColor,
      );
      Get.offAllNamed(kLoginScreenRoute);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  void changeTabIndex({int? index}) {
    if(index==null) {
      if(tabController.index==0) {
        Get.back();
        return;
      } else if(tabController.index==1) {
        tabController.animateTo(0);
      } else if(tabController.index==2) {
        tabController.animateTo(1);
      }
      return;
    }
    tabController.animateTo(index);
  }

  void onBackButton() {
    if(tabController.index==0) {
      Get.back();
      return;
    } else if(tabController.index == 1) {
      changeTabView(index: 0);
      otpController.clear();
      return;
    } else if(tabController.index == 2) {
      changeTabView(index: 1);
      newPasswordController.clear();
      confirmNewPasswordController.clear();
      return;
    }
  }

  void changeTabView({
    required int index,
  }) {
    tabController.animateTo(index);
  }

  @override
  void onInit() {
    tabController = TabController(length: 3, vsync: this,);
    tabController.addListener((){
      if(tabController.index==0) {
        screenTitle.value = "Forgot Password";
      } else if(tabController.index==1) {
        screenTitle.value = "Confirm OTP";
      } else if(tabController.index==2) {
        screenTitle.value = "Enter New Password OTP";
      }
    });
    super.onInit();
  }

  @override
  void dispose() {
    emailController.dispose();
    tabController.dispose();
    super.dispose();
  }
}