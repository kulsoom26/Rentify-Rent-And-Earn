import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/notification_configuration.dart';
import 'package:rental_app/web_services/auth_service.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:rental_app/web_services/notifications_services.dart';

class LoginController extends GetxController {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );

  final AuthService _service = AuthService();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RxString loginEmailErrorMsg = ''.obs, loginPasswordErrorMsg = "".obs;
  RxBool isObSecureLoginPass = true.obs;

  Future<void> signInWithGoogle() async {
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
      print(userCredential);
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

          return;
        } else {
          Get.offAllNamed(kRenteeBottomBarScreenRoute);
          return;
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

  Future<void> signInWithApple() async {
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
      print(userCredential);
      final bool isNewUser =
          userCredential.additionalUserInfo?.isNewUser ?? false;
      print(isNewUser);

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

          return;
        } else {
          Get.offAllNamed(kRenteeBottomBarScreenRoute);
          return;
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

  void login() async {
    if (!validateSignInEmail() || !validateSignInPassword()) {
      return;
    }
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.signInUser(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
    Get.back();
    if (result is UserModel) {
      if (emailController.text.trim() == "admin@gmail.com") {
        Get.offAllNamed(kAdminDashboardScreenRoute);
        return;
      }
      try {
        String? fcmToken = await NotificationConfiguration.getFcmToken();
        bool isTokenAdded = await NotificationsServices().addNotificationToken(
          notificationId: fcmToken!,
        );
        if (isTokenAdded) {
          log("Notification token successfully updated on backend.");
        }
      } catch (e) {
        log("Failed to update notification token: $e");
      }
      Get.offAllNamed(kRenteeBottomBarScreenRoute);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  bool validateSignInEmail() {
    if (emailController.text.isEmpty) {
      loginEmailErrorMsg.value = "Please enter email address";
    } else if (!GetUtils.isEmail(emailController.text)) {
      loginEmailErrorMsg.value = "Please enter valid email address";
    } else {
      loginEmailErrorMsg.value = "";
    }
    return loginEmailErrorMsg.isEmpty;
  }

  bool validateSignInPassword() {
    if (passwordController.text.isEmpty) {
      loginPasswordErrorMsg.value = "Please enter password";
    } else {
      loginPasswordErrorMsg.value = "";
    }
    return loginPasswordErrorMsg.isEmpty;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
