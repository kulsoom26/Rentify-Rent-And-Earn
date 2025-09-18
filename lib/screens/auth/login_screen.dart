import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/auth/controller/login_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../custom_widgets/custom_error_msg.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: customAppbar(title: ''),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(16)),
                Text(
                  "Welcome Back!",
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: getHeight(8)),
                Text(
                  "Log In to your Rentify account and feel the\npower of a community that shares.!",
                  style: AppStyles.greyTextStyle().copyWith(
                    fontSize: 15.sp,
                  ),
                ),
                SizedBox(height: getHeight(40)),
                Text(
                  "Email",
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: getHeight(8)),
                CustomTextField(
                  controller: controller.emailController,
                  hintText: 'Enter email',
                  prefix: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: getHeight(13),
                    ),
                    child: Image.asset(
                      kUserIcon,
                      height: getHeight(22),
                      width: getWidth(22),
                    ),
                  ),
                  onChanged: (value) {
                    controller.validateSignInEmail();
                  },
                ),
                Obx(() {
                  if (controller.loginEmailErrorMsg.isNotEmpty) {
                    return CustomErrorMsg(
                      errorMsg: controller.loginEmailErrorMsg.value,
                    );
                  }
                  return const SizedBox.shrink();
                }),
                SizedBox(height: getHeight(18)),
                Text(
                  "Password",
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                ),
                SizedBox(height: getHeight(8)),
                Obx(() {
                  return CustomTextField(
                    controller: controller.passwordController,
                    hintText: 'Insert your password here',
                    isObscure: controller.isObSecureLoginPass.value,
                    prefix: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: getHeight(13),
                      ),
                      child: Image.asset(
                        kKeyIcon,
                        height: getHeight(22),
                        width: getWidth(22),
                      ),
                    ),
                    suffix: InkWell(
                      onTap: () {
                        controller.isObSecureLoginPass.value =
                            !controller.isObSecureLoginPass.value;
                      },
                      child: Icon(
                        controller.isObSecureLoginPass.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: kGreyColor,
                        size: 18.sp,
                      ),
                    ),
                    onChanged: (value) {
                      controller.validateSignInPassword();
                    },
                  );
                }),
                Obx(() {
                  if (controller.loginPasswordErrorMsg.isNotEmpty) {
                    return CustomErrorMsg(
                      errorMsg: controller.loginPasswordErrorMsg.value,
                    );
                  }
                  return const SizedBox.shrink();
                }),
                SizedBox(height: getHeight(28)),
                CustomButton(
                  title: 'Log in',
                  onTap: controller.login,
                  // onTap: (){
                  //   Get.offAllNamed(kAdminDashboardScreenRoute);
                  // },
                ),
                SizedBox(height: getHeight(12)),
                Center(
                  child: InkWell(
                    onTap: () {
                      Get.toNamed(kForgotPasswordScreenRoute);
                    },
                    child: Text(
                      "Forgot password?",
                      style: AppStyles.greyTextStyle(),
                    ),
                  ),
                ),
                SizedBox(height: getHeight(42)),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: getHeight(1),
                      width: getWidth(343),
                      decoration: const BoxDecoration(
                        color: kGreyShade6Color,
                      ),
                    ),
                    Container(
                      height: getHeight(26),
                      width: getWidth(47),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        color: kGreyShade5Color,
                      ),
                      child: Center(
                        child: Text(
                          "OR",
                          style: AppStyles.interTextStyle().copyWith(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: kPurpleColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(42)),
                GestureDetector(
                  onTap: () {
                    controller.signInWithGoogle();
                  },
                  child: Container(
                    height: getHeight(50),
                    width: getWidth(343),
                    padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: kWhiteColor,
                      border: Border.all(color: kGreyShade4Color, width: 0.8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          kGoogleIcon,
                          height: getHeight(24),
                          width: getWidth(24),
                        ),
                        Text(
                          'Sign in with Google',
                          textAlign: TextAlign.center,
                          style: AppStyles.interTextStyle()
                              .copyWith(fontSize: 16.sp),
                        ),
                        SizedBox(
                          width: getWidth(24),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: getHeight(10)),
                if (Platform.isIOS)
                  GestureDetector(
                    onTap: () {
                      controller.signInWithApple();
                    },
                    child: Container(
                      height: getHeight(50),
                      width: getWidth(343),
                      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: kWhiteColor,
                        border: Border.all(color: kGreyShade4Color, width: 0.8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            kAppleIcon,
                            height: getHeight(24),
                            width: getWidth(24),
                          ),
                          Text(
                            'Sign in with Apple',
                            textAlign: TextAlign.center,
                            style: AppStyles.interTextStyle()
                                .copyWith(fontSize: 16.sp),
                          ),
                          SizedBox(
                            width: getWidth(24),
                          )
                        ],
                      ),
                    ),
                  ),
                SizedBox(height: getHeight(10)),
                // Container(
                //   height: getHeight(50),
                //   width: getWidth(343),
                //   padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(8),
                //     color: kWhiteColor,
                //     border: Border.all(color: kGreyShade4Color, width: 0.8),
                //   ),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       Image.asset(
                //         kFacebookIcon,
                //         height: getHeight(24),
                //         width: getWidth(24),
                //       ),
                //       Text(
                //         'Sign in with Facebook',
                //         textAlign: TextAlign.center,
                //         style: AppStyles.interTextStyle().copyWith(fontSize: 16.sp),
                //       ),
                //       SizedBox(
                //         width: getWidth(24),
                //       )
                //     ],
                //   ),
                // ),
                SizedBox(height: getHeight(20)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
