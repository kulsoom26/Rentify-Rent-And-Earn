import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RentalStartedScreen extends StatelessWidget {
  final bool isCustomer;

  const RentalStartedScreen({super.key, required this.isCustomer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/successful.gif',
                height: getHeight(221),
                width: getWidth(290),
              ),
              Text(
                'Rental Started Successfully',
                style: AppStyles.darkGreyTextStyle().copyWith(fontSize: 16.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 1.5.h),
              Text(
                'Enjoy your rental period. You can track or extend the booking from the dashboard.',
                textAlign: TextAlign.center,
                style: AppStyles.darkGreyTextStyle(),
              ),
              SizedBox(height: getHeight(150)),
              CustomButton(
                title: 'Booking',
                onTap: () {
                  if (isCustomer) {
                    Get.close(2);
                  } else {
                    Get.close(3);
                  }
                },
              ),
              SizedBox(height: getHeight(10)),
              CustomButton(
                title: 'Home',
                textColor: kPrimaryColor,
                borderColor: kPrimaryColor,
                colors: const [kWhiteColor, kWhiteColor],
                onTap: () {
                  if (isCustomer) {
                    Get.offAllNamed(kRenteeBottomBarScreenRoute);
                  } else {
                    Get.offAllNamed(kRenterBottomBarScreenRoute);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
