import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              kLogo,
              height: getHeight(87),
              width: getWidth(312),
            ),
            SizedBox(height: getHeight(44)),
            Text(
              'Welcome to Rentify',
              style: AppStyles.blackTextStyle()
                  .copyWith(fontSize: 20.sp, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: getHeight(8)),
            Text(
              'Discover, rent, and earn by sharing items\nin your community.',
              textAlign: TextAlign.center,
              style: AppStyles.greyTextStyle()
                  .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: getHeight(32)),
            CustomButton(
                title: 'Log in',
                onTap: () {
                  Get.toNamed(kLoginScreenRoute);
                }),
            SizedBox(height: getHeight(12)),
            CustomButton(
              title: 'Sign up',
              colors: const [kWhiteColor, kWhiteColor],
              textColor: kDarkGreyColor,
              borderColor: kGreyShade2Color,
              onTap: () {
                Get.toNamed(kRegisterScreenRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
