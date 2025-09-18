import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: getHeight(121)),
          Image.asset(
            'assets/payment.gif',
            height: getHeight(221),
            width: getWidth(190),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
            child: Text(
              'You must return the item on the agreed upon date. Any delay or damage may result in additional charges or forfeiture of the deposit.',
              textAlign: TextAlign.center,
              style: AppStyles.greyTextStyle().copyWith(
                fontSize: 14.sp,
                color: kGreyShade24Color,
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
            child: CustomButton(
              title: 'Booking',
              onTap: () {},
            ),
          ),
          SizedBox(height: getHeight(19)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
            child: CustomButton(
              title: 'Home',
              onTap: () {
                Get.toNamed(kRenteeBottomBarScreenRoute);
              },
              colors: const [kBgColor, kBgColor],
              textColor: kPrimaryColor,
              borderColor: kPrimaryColor,
            ),
          ),
          SizedBox(height: getHeight(131)),
        ],
      ),
    );
  }
}
