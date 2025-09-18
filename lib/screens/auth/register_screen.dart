import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_error_msg.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/auth/controller/register_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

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
                  "Let’s explore together!",
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: getHeight(8)),
                Text(
                  "Create your Rentify account and feel the\npower of a community that shares.",
                  style: AppStyles.greyTextStyle().copyWith(fontSize: 15.sp),
                ),
                SizedBox(height: getHeight(40)),
                Text(
                  "Email",
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                ),
                SizedBox(height: getHeight(8)),
                CustomTextField(
                  controller: controller.emailController,
                  hintText: 'Enter email',
                  prefix: Padding(
                    padding: EdgeInsets.symmetric(vertical: getHeight(13)),
                    child: Image.asset(
                      kUserIcon,
                      height: getHeight(22),
                      width: getWidth(22),
                    ),
                  ),
                  onChanged: (value) {
                    controller.validateSignUpEmail();
                  },
                ),
                Obx(() {
                  if (controller.emailErrorMsg.isNotEmpty) {
                    return CustomErrorMsg(
                      errorMsg: controller.emailErrorMsg.value,
                    );
                  }
                  return const SizedBox.shrink();
                }),
                SizedBox(height: getHeight(18)),
                Text(
                  "Phone number",
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                ),
                SizedBox(height: getHeight(8)),
                CustomTextField(
                  controller: controller.phoneController,
                  hintText: 'Enter your phone number',
                  textInputType: TextInputType.phone,
                  onChanged: (value) {
                    controller.validateSignUpPhoneNo();
                  },
                ),
                Obx(() {
                  if (controller.phoneNumberErrorMsg.isNotEmpty) {
                    return CustomErrorMsg(
                      errorMsg: controller.phoneNumberErrorMsg.value,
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
                    isObscure: controller.isObSecure.value,
                    prefix: Padding(
                      padding: EdgeInsets.symmetric(vertical: getHeight(13)),
                      child: Image.asset(
                        kKeyIcon,
                        height: getHeight(22),
                        width: getWidth(22),
                      ),
                    ),
                    suffix: InkWell(
                      onTap: () {
                        controller.isObSecure.toggle();
                      },
                      child: Icon(
                        controller.isObSecure.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: kGreyColor,
                        size: 18.sp,
                      ),
                    ),
                    onChanged: (value) {
                      controller.validateSignUpPassword();
                    },
                  );
                }),
                Obx(() {
                  if (controller.passwordErrorMsg.isNotEmpty) {
                    return CustomErrorMsg(
                      errorMsg: controller.passwordErrorMsg.value,
                    );
                  }
                  return const SizedBox.shrink();
                }),
                Row(
  children: [
    GestureDetector(
      onTap: () {
        controller.isAgree.value = !controller.isAgree.value;
      },
      child: Obx(
        () => Container(
          height: getHeight(15),
          width: getWidth(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: kBlackShade3Color),
            color: controller.isAgree.value ? kBlackShade3Color : kWhiteColor,
          ),
          child: controller.isAgree.value
              ? Center(
                  child: Icon(
                    Icons.check,
                    color: kWhiteColor,
                    size: getWidth(12),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ),
    ),
    SizedBox(width: getWidth(5)),
    Expanded(
      child: GestureDetector(
        onTap: () {
          Get.toNamed(kEULARoute);
        },
        child: RichText(
          text: TextSpan(
            text: 'I agree to the ',
            style: AppStyles.greyTextStyle().copyWith(
              color: kBlackShade3Color,
              fontSize: 14.sp,
            ),
            children: [
              TextSpan(
                text: 'terms and conditions',
                style: AppStyles.greyTextStyle().copyWith(
                  decoration: TextDecoration.underline,
                  color: kBlackShade3Color,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ],
),

                
                SizedBox(height: getHeight(28)),
                CustomButton(
                  title: 'Create account',
                  onTap: controller.register,
                ),
                SizedBox(height: getHeight(16)),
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
                              color: kPurpleColor),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(29)),
                GestureDetector(
                  onTap: () {
                    controller.signUpWithGoogle();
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
                          'Sign up with Google',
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
                      controller.signUpWithApple();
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
                            'Sign up with Apple',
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
