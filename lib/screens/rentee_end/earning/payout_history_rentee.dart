import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/withdraw_widget.dart';
import 'package:rental_app/screens/rentee_end/earning/controller/earnings_controller2.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PayoutHistoryScreen2 extends StatelessWidget {
  final EarningsController2 controller = Get.find();

  PayoutHistoryScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'Payout History'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(20)),
            Obx(() {
              if (controller.walletHistory.isEmpty) {
                return Center(child: Text("No record found",style:
                            AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),));
              } else {
                final groupedPayments = groupBy(
                  controller.walletHistory,
                  (payment) => DateFormat('yyyy-MM-dd')
                      .format(DateTime.parse(payment["createdAt"])),
                );

                return Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: getHeight(10)),
                    itemCount: groupedPayments.keys.length,
                    itemBuilder: (context, index) {
                      final dateKey = groupedPayments.keys.elementAt(index);
                      final payments = groupedPayments[dateKey]!;
                      String displayDate = dateKey ==
                              DateFormat('yyyy-MM-dd').format(DateTime.now())
                          ? 'Today'
                          : DateFormat('MMM dd, yyyy')
                              .format(DateTime.parse(dateKey));

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: getHeight(1),
                                width: getWidth(117),
                                color: kGreyShade27Color,
                              ),
                              Text(
                                displayDate,
                                style: GoogleFonts.manrope(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(
                                height: getHeight(1),
                                width: getWidth(117),
                                color: kGreyShade27Color,
                              ),
                            ],
                          ),
                          SizedBox(height: getHeight(24)),
                          ...payments.map((paymentData) {
                            return withdrawalWidget(paymentData, controller.user.value);
                          }),
                        ],
                      );
                    },
                  ),
                );
              }
            })
          ],
        ),
      ),
    );
  }
}
