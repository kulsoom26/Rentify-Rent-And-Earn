import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:rental_app/utils/notification_configuration.dart'
    show NotificationConfiguration;
import 'package:rental_app/web_services/notifications_services.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../custom_widgets/custom_snackbar.dart';
import '../../../models/user_model.dart';
import '../../../utils/app_strings.dart';
import '../../../web_services/auth_service.dart';

class RegisterController extends GetxController {
  final AuthService _service = AuthService();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  RxString emailErrorMsg = ''.obs,
      phoneNumberErrorMsg = "".obs,
      passwordErrorMsg = "".obs;
  RxBool isObSecure = true.obs;
  RxBool isAgree = false.obs;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );

  Future<void> signUpWithGoogle() async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      await _googleSignIn.signOut();
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        Get.back();
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      final bool isNewUser =
          userCredential.additionalUserInfo?.isNewUser ?? false;

      final String? firebaseIdToken = await userCredential.user?.getIdToken();
      if (firebaseIdToken == null) {
        Get.back();
        showCustomSnackbar("Error", "Failed to retrieve Firebase ID token.");
        return;
      }

      final result = await _service.signInWithSocial(idToken: firebaseIdToken);

      Get.back();

      if (result is UserModel) {
        if (result.email == "admin@gmail.com") {
          Get.offAllNamed(kAdminDashboardScreenRoute);
          return;
        }

        try {
          String? fcmToken = await NotificationConfiguration.getFcmToken();
          bool isTokenAdded =
              await NotificationsServices().addNotificationToken(
            notificationId: fcmToken!,
          );
          if (isTokenAdded) {
            log("Notification token successfully updated on backend.");
          }
        } catch (e) {
          log("Failed to update notification token: $e");
        }
        
        if (isNewUser) {
          Get.offAllNamed(
            kPersonalDetailsScreenRoute,
            arguments: {
              'name': userCredential.user?.displayName ?? '',
            },
          );
        } else {
          Get.offAllNamed(kRenteeBottomBarScreenRoute);
        }
      } else {
        showCustomSnackbar("Error", result.toString());
        log(result.toString());
      }
    } catch (e) {
      Get.back();
      showCustomSnackbar("Error", e.toString());
      log(e.toString());
    }
  }

  Future<void> signUpWithApple() async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthProvider = OAuthProvider("apple.com");
      final AuthCredential credential = oauthProvider.credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      final bool isNewUser =
          userCredential.additionalUserInfo?.isNewUser ?? false;

      final String? firebaseIdToken = await userCredential.user?.getIdToken();
      if (firebaseIdToken == null) {
        Get.back();
        showCustomSnackbar("Error", "Failed to retrieve Firebase ID token.");
        return;
      }

      final result = await _service.signInWithSocial(idToken: firebaseIdToken);

      Get.back();

      if (result is UserModel) {
        if (result.email == "admin@gmail.com") {
          Get.offAllNamed(kAdminDashboardScreenRoute);
          return;
        }

        try {
          String? fcmToken = await NotificationConfiguration.getFcmToken();
          bool isTokenAdded =
              await NotificationsServices().addNotificationToken(
            notificationId: fcmToken!,
          );
          if (isTokenAdded) {
            log("Notification token successfully updated on backend.");
          }
        } catch (e) {
          log("Failed to update notification token: $e");
        }
        String name = '';
        if (appleCredential.givenName != null ||
            appleCredential.familyName != null) {
          name =
              '${appleCredential.givenName ?? ''} ${appleCredential.familyName ?? ''}'
                  .trim();
        }
        if (isNewUser) {
          Get.offAllNamed(
            kPersonalDetailsScreenRoute,
            arguments: {
              'name': name,
            },
          );
        } else {
          Get.offAllNamed(kRenteeBottomBarScreenRoute);
        }
      } else {
        showCustomSnackbar("Error", result.toString());
      }
    } catch (e) {
      Get.back();
      showCustomSnackbar("Error", e.toString());
      log(e.toString());
    }
  }

  void register() async {
    if (isAgree.isFalse) {
      showCustomSnackbar(
          "Error", "Please agree to our platform's terms and conditions");
      return;
    }
    if (!validateSignUpEmail() &&
        !validateSignUpPassword() &&
        !validateSignUpPhoneNo()) {
      return;
    }
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    UserModel userModel = UserModel.empty();
    userModel.email = emailController.text.trim();
    userModel.phoneNumber = phoneController.text;
    userModel.password = passwordController.text;
    var result = await _service.signUpUser(userModel: userModel);
    Get.back();
    if (result is UserModel) {
      try {
        String? fcmToken = await NotificationConfiguration.getFcmToken();
        bool isTokenAdded = await NotificationsServices().addNotificationToken(
          notificationId: fcmToken!,
        );
        if (isTokenAdded) {
          log("Notification token successfully updated on backend after registration.");
        }
      } catch (e) {
        log("Failed to update notification token after registration: $e");
      }
      Get.offAllNamed(kPersonalDetailsScreenRoute);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  bool validateSignUpEmail() {
    if (emailController.text.isEmpty) {
      emailErrorMsg.value = "Please enter email address";
    } else if (!GetUtils.isEmail(emailController.text)) {
      emailErrorMsg.value = "Please enter valid email address";
    } else {
      emailErrorMsg.value = "";
    }
    return emailErrorMsg.isEmpty;
  }

  bool validateSignUpPhoneNo() {
    if (phoneController.text.isEmpty) {
      phoneNumberErrorMsg.value = "Please enter phone number";
    } else {
      phoneNumberErrorMsg.value = "";
    }
    return phoneNumberErrorMsg.isEmpty;
  }

  bool validateSignUpPassword() {
    if (passwordController.text.isEmpty) {
      passwordErrorMsg.value = "Please enter password";
    } else if (passwordController.text.length < 8) {
      passwordErrorMsg.value = "Password is too short";
    } else {
      passwordErrorMsg.value = "";
    }
    return passwordErrorMsg.isEmpty;
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }
}
