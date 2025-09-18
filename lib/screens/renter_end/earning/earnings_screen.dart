import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/withdraw_widget.dart';
import 'package:rental_app/screens/renter_end/earning/controller/earnings_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../custom_widgets/custom_textfield.dart';

class EarningsScreen extends StatelessWidget {
  final EarningsController controller = Get.put(EarningsController());

  EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(85)),
            totalEarningsContainer(context),
            SizedBox(height: getHeight(24)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Payout History',
                  style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'ClashDisplay'),
                ),
                InkWell(
                  onTap: () {
                    Get.toNamed(kPayoutHistoryScreenRoute);
                  },
                  child: Text(
                    'View All',
                    style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'SFProDisplay'),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(14)),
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

  Widget totalEarningsContainer(BuildContext context) {
    return Container(
      height: getHeight(100),
      width: getWidth(335),
      padding: EdgeInsets.symmetric(
          vertical: getHeight(22), horizontal: getWidth(16)),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [kPrimaryColor, kSecondaryColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: kBlueShadeColor.withOpacity(0.02),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Current Balance',
                  style: AppStyles.whiteTextStyle().copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      fontFamily: 'SFProDisplay')),
              SizedBox(height: getHeight(10)),
              Obx(
               ()=> Text('\$ ${controller.walletBalance.value}',
                    style: AppStyles.whiteTextStyle().copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        fontFamily: 'SFProDisplay')),
              ),
            ],
          ),
          CustomButton(
            height: 36,
            width: 124,
            borderRadius: 8,
            title: 'TOP UP',
            borderColor: kWhiteColor,
            colors: const [Colors.transparent, Colors.transparent],
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                      backgroundColor: kWhiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      titlePadding: EdgeInsets.zero,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: getWidth(12), vertical: getHeight(20)),
                      title: Stack(
                        children: [
                          Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 12.0),
                              child: Text(
                                "Top Up",
                                style: AppStyles.blackTextStyle().copyWith(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 20,
                            top: 15,
                            child: InkWell(
                              onTap: () {
                                Get.back();
                              },
                              child: Container(
                                height: getHeight(18),
                                width: getWidth(18),
                                decoration: const BoxDecoration(
                                  color: kPrimaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.close,
                                    color: kWhiteColor,
                                    size: 16.sp,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Amount",
                            style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 16.sp,
                            ),
                          ),
                          SizedBox(height: getHeight(8)),
                          CustomTextField(
                            controller: controller.amount,
                            hintText: 'Enter amount',
                            onChanged: (value) {
                              controller.amountVal.value = value;
                            },
                          ),
                          SizedBox(height: getHeight(20)),
                          Obx(
                            () => CustomButton(
                              title: controller.isLoading.value
                                  ? "Processing..."
                                  : 'Top Up | CAD ${controller.amountVal.value}',
                              onTap: controller.isLoading.value
                                  ? null
                                  : () => controller.handleTopUp(),
                            ),
                          ),
                        ],
                      ));
                },
              );
            },
          )
        ],
      ),
    );
  }
}
