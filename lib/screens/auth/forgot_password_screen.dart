import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/auth/controller/forgot_password_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../custom_widgets/custom_error_msg.dart';

class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (canPop, result) {
        // controller.onBackButton();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Obx(() {
            return customAppbar(
              title: controller.screenTitle.value,
              fontFamily: 'SFProDisplay',
              onBackButtonTap: () {
                controller.onBackButton();
              },
            );
          }),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: TabBarView(
            controller: controller.tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              EmailWidget(),
              OTPFieldWidget(),
              ResetPasswordWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class EmailWidget extends StatelessWidget {
  const EmailWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ForgotPasswordController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: getHeight(17)),
        Text(
          "Please enter your email address to reset your password.",
          style: AppStyles.greyTextStyle().copyWith(
            fontSize: 15.sp,
          ),
        ),
        SizedBox(height: getHeight(25)),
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
            controller.validateEmail();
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
        const Spacer(),
        CustomButton(
          title: 'Submit',
          onTap: controller.onForgotButton,
        ),
        SizedBox(
          height: getHeight(60),
        ),
      ],
    );
  }
}

class ResetPasswordWidget extends StatelessWidget {
  const ResetPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ForgotPasswordController>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Your account has been verified Enter your new password.",
          textAlign: TextAlign.start,
          style: AppStyles.greyTextStyle().copyWith(
            fontSize: 15.sp,
          ),
        ),
        SizedBox(height: Adaptive.sp(15)),
        Obx(() {
          return CustomTextField(
            controller: controller.newPasswordController,
            hintText: 'Enter Password',
            isObscure: controller.isShow.value,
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
                controller.isShow.value = !controller.isShow.value;
              },
              child: Icon(
                controller.isShow.value
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: kGreyColor,
                size: 18.sp,
              ),
            ),
            onChanged: (value) {
              controller.validatePassword();
            },
          );
        }),
        Obx(() {
          if (controller.newPasswordErrorMsg.isNotEmpty) {
            return CustomErrorMsg(
              errorMsg: controller.newPasswordErrorMsg.value,
            );
          }
          return const SizedBox.shrink();
        }),
        SizedBox(height: Adaptive.sp(15)),
        Obx(() {
          return CustomTextField(
            controller: controller.confirmNewPasswordController,
            hintText: 'Enter Confirm Password',
            isObscure: controller.isShow1.value,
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
                controller.isShow1.value = !controller.isShow1.value;
              },
              child: Icon(
                controller.isShow1.value
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: kGreyColor,
                size: 18.sp,
              ),
            ),
            onChanged: (value) {
              controller.validateConfirmPassword();
            },
          );
        }),
        Obx(() {
          if (controller.confirmPasswordErrorMsg.isNotEmpty) {
            return CustomErrorMsg(
              errorMsg: controller.confirmPasswordErrorMsg.value,
            );
          }
          return const SizedBox.shrink();
        }),
        const Spacer(),
        CustomButton(
          title: 'Confirm Password',
          onTap: controller.onConfirmPassword,
        ),
        SizedBox(
          height: getHeight(60),
        ),
      ],
    );
  }
}

class OTPFieldWidget extends StatelessWidget {
  const OTPFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ForgotPasswordController>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Please enter your 5 digit code to reset your password.",
          textAlign: TextAlign.start,
          style: AppStyles.greyTextStyle().copyWith(
            fontSize: 15.sp,
          ),
        ),
        SizedBox(height: Adaptive.sp(15)),
        Pinput(
          controller: controller.otpController,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          length: 4,
          defaultPinTheme: PinTheme(
            height: Adaptive.sp(30),
            width: Adaptive.sp(30),
            textStyle: AppStyles.greyTextStyle().copyWith(
              fontSize: 15.sp,
            ),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.black,
                ),
              ),
            ),
          ),
          showCursor: true,
          onChanged: (_) {
            controller.validateOtp();
          },
          onCompleted: (pin) {},
        ),
        Obx(() {
          if (controller.otpErrorMsg.isNotEmpty) {
            return CustomErrorMsg(
              errorMsg: controller.otpErrorMsg.value,
            );
          }
          return const SizedBox.shrink();
        }),
        const Spacer(),
        CustomButton(
          title: 'Submit OTP',
          onTap: controller.onOtpSubmit,
        ),
        SizedBox(
          height: getHeight(60),
        ),
      ],
    );
  }
}
