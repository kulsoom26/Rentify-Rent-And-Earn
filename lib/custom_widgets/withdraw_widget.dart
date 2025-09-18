import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

Widget withdrawalWidget(Map<String, dynamic> payment, UserModel? user) {
  // Parse the 'createdAt' field to a DateTime.
  DateTime paymentTime = DateTime.parse(payment["createdAt"]);
  // If a transaction type exists, use it; otherwise, default to 'Withdrawal'.
  String transactionType = payment["transactionType"] ?? "Withdrawal";

  return Container(
    height: getHeight(48),
    width: getWidth(336),
    margin: EdgeInsets.only(bottom: getHeight(24)),
    child: Row(
      children: [
        Container(
          height: getHeight(48),
          width: getWidth(48),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: kPrimaryColor,
          ),
          child: Center(
            child: Transform.flip(
              flipY: true,
              child: const Icon(
                Icons.arrow_outward,
                color: kWhiteColor,
              ),
            ),
          ),
        ),
        SizedBox(width: getWidth(16)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user!.name,
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                fontFamily: 'SFProDisplay',
              ),
            ),
            SizedBox(height: getHeight(2)),
            Text(
              "Payment Credit",
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                fontFamily: 'SFProDisplay',
                color: kBlackShade6Color,
              ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              DateFormat('h:mm a').format(paymentTime),
              style: GoogleFonts.manrope(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: getHeight(6)),
            Text(
              '\$${payment["amount"]}',
              style: GoogleFonts.manrope(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: transactionType == 'Withdrawal'
                    ? kPrimaryColor
                    : kBlackShade7Color,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
