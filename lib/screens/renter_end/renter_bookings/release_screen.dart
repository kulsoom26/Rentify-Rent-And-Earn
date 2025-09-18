import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';


class ReleaseScreen extends StatelessWidget {
  const ReleaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    RenterBookingsController controller = Get.put(RenterBookingsController());
    final Map<String, dynamic> args = Get.arguments;
    final String bookingId = args['bookingId'];
    final String profileImage = args['profileImage'];
    final String name = args['name'];
    final String email = args['email'];
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(9.5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: getHeight(119)),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: kPrimaryColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(profileImage),
                ),
              ),
            ),
            SizedBox(height: getHeight(40)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Name: ',
                  style: AppStyles.darkGreyTextStyle()
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 16.sp),
                ),
                SizedBox(
                  width: getWidth(5),
                ),
                Text(name)
              ],
            ),
            SizedBox(height: getHeight(10)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Email: ',
                  style: AppStyles.darkGreyTextStyle()
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 16.sp),
                ),
                SizedBox(
                  width: getWidth(5),
                ),
                Text(email)
              ],
            ),
            SizedBox(height: getHeight(383)),
            Center(
              child: Obx(
                () => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : CustomButton(
                        height: 50,
                        width: 343,
                        textSize: 16,
                        title: 'Cofirm Release',
                        onTap: () {
                          controller.updateBooking(bookingId, "rentout");
                          
                          
                        }),
              ),
            ),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }
}
