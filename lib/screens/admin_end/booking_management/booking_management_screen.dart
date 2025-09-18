import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/booking_widget.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/admin_end/booking_management/controller/booking_management_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class BookingManagementScreen extends StatelessWidget {
  BookingManagementScreen({super.key});

  final BookingManagementController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: 'Booking Management',
          textColor: kBlackColor,
          fontFamily: 'ClashDisplay'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(30)),
            CustomTextField(
              height: 48,
              hintText: "Search here",
              hintColor: kGreyShade7Color.withOpacity(0.7),
              fillColor: kGreyShade13Color,
              borderColor: kGreyShade13Color,
              borderRadius: 22,
              prefix: Icon(
                Icons.search,
                color: kGreyShade7Color.withOpacity(0.7),
              ),
              onChanged: controller.searchBookingByName,
              controller: TextEditingController(),
            ),
            SizedBox(height: getHeight(29)),
            Container(
              decoration: BoxDecoration(
                  color: kGreyShade2Color,
                  borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  Expanded(
                    child: Obx(() => CustomButton(
                          height: 38,
                          width: 171,
                          title: "Completed",
                          onTap: controller.showcompletedBookings,
                          colors: controller.isCompletedSelected.value
                              ? [kPrimaryColor, kPrimaryColor]
                              : [kGreyShade2Color, kGreyShade2Color],
                          textColor: controller.isCompletedSelected.value
                              ? kWhiteColor
                              : kGreyShade12Color,
                          textSize: 14,
                        )),
                  ),
                  Expanded(
                    child: Obx(
                      () => CustomButton(
                        height: 38,
                        width: 171,
                        title: "Active",
                        onTap: controller.showactiveBookings,
                        colors: controller.isCompletedSelected.value
                            ? [Colors.grey.shade300, Colors.grey.shade300]
                            : [kPrimaryColor, kPrimaryColor],
                        textColor: controller.isCompletedSelected.value
                            ? kGreyShade12Color
                            : kWhiteColor,
                        textSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(24)),
            Obx(() {
              if (controller.filteredBookings.isEmpty) {
                return Center(
                  child: Text(
                    "No bookings available",
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
                  ),
                );
              }

              return Expanded(
                child: ListView.builder(
                  itemCount: controller.filteredBookings.length,
                  itemBuilder: (context, index) {
                    final booking = controller.filteredBookings[index];
                    return BookingWidget(booking: booking);
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
