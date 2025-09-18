import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../custom_widgets/custom_button.dart';

class RenteeDetailScreen extends StatelessWidget {
  RenteeDetailScreen({super.key});

  final RequestModelRenter renter = Get.arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "Rentee Profile", textColor: kBlackColor),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          children: [
            SizedBox(height: getHeight(25)),
            CircleAvatar(
              radius: getWidth(50),
              backgroundImage: renter.customerData[0]["profilePicture"] == ''
                  ? AssetImage(kDummy)
                  : NetworkImage(renter.customerData[0]["profilePicture"]),
            ),
            SizedBox(height: getHeight(10)),
            Text(
              renter.customerData[0]["name"] ?? '',
              style: GoogleFonts.mulish(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: kSecondaryColor),
            ),
            SizedBox(height: getHeight(10)),
            Text(
              renter.customerData[0]["bio"] ?? 'No Bio',
              textAlign: TextAlign.center,
              style: GoogleFonts.mulish(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: kSecondaryColor),
            ),
            SizedBox(height: getHeight(10)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on,
                  color: kGreyShade20Color,
                  size: 16.sp,
                ),
                SizedBox(width: getWidth(3)),
                SizedBox(
                  width: getWidth(300),
                  child: Text(
                    renter.customerData[0]["location"] ?? 'No Location',
                    textAlign: TextAlign.center,
                    style: AppStyles.greyTextStyle()
                        .copyWith(fontSize: 15.sp, color: kGreyShade20Color),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(10)),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: getWidth(24), vertical: getHeight(24)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        renter.customerData[0]["averageRating"] != null
                            ? renter.customerData[0]["averageRating"]
                                .toStringAsFixed(1)
                            : 0,
                        style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: kSecondaryColor,
                        ),
                      ),
                      SizedBox(height: getHeight(8)),
                      Row(
                        children: List.generate(5, (index) {
                          int rating =
                              renter.customerData[0]["averageRating"] ?? 0;

                          return Icon(
                            index < rating ? Icons.star : Icons.star_border,
                            color: kOrangeColor,
                            size: 22.sp,
                          );
                        }),
                      ),
                      SizedBox(height: getHeight(8)),
                      Text(
                        "Based on ${renter.customerData[0]["reviews"].length} review",
                        style: AppStyles.greyTextStyle().copyWith(
                            fontSize: 13.sp,
                            color: kGreyShade20Color,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(5, (index) {
                      int starRating = 5 - index;
                      var reviews = renter.customerData.isNotEmpty &&
                              renter.customerData[0]["reviews"] != null
                          ? renter.customerData[0]["reviews"] as List
                          : [];
                      int count = reviews
                          .where((comment) =>
                              comment is Map<String, dynamic> &&
                              comment["stars"] == starRating)
                          .length;

                      return _buildRatingBar(starRating, count);
                    }),
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(8)),
            renter.customerData[0]["reviews"].length == 0
                ? SizedBox(
                    height: getHeight(200),
                    child: Center(
                      child: Text(
                        "No reviews yet",
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 16.sp),
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: renter.customerData[0]["reviews"].length,
                    itemBuilder: (context, index) {
                      final comment = renter.customerData[0]["reviews"][index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: getHeight(16)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: getWidth(18),
                                  backgroundImage: comment["reviewer"]
                                              ["profilePicture"] ==
                                          ''
                                      ? AssetImage(kDummy)
                                      : NetworkImage(comment["reviewer"]
                                          ["profilePicture"]),
                                ),
                                SizedBox(width: getWidth(8)),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      comment["reviewer"]["name"] ?? '',
                                      style: GoogleFonts.mulish(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: kBlackShade5Color),
                                    ),
                                    Row(
                                      children: [
                                        Row(
                                          children: List.generate(5, (index) {
                                            return Icon(
                                              index < comment["stars"].round()
                                                  ? Icons.star
                                                  : Icons.star_border,
                                              color: kOrangeShadeColor,
                                              size: 16.sp,
                                            );
                                          }),
                                        ),
                                        SizedBox(width: getWidth(4)),
                                        // Text(
                                        //   timeago.format(comment.time),
                                        //   style: GoogleFonts.mulish(
                                        //       fontSize: 14.sp,
                                        //       fontWeight: FontWeight.w500,
                                        //       color: kBlackShade5Color),
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: getHeight(12)),
                            Text(
                              comment["description"] ?? '',
                              style: AppStyles.greyTextStyle().copyWith(
                                  fontSize: 14.sp,
                                  fontFamily: 'SFProDisplay',
                                  color: kBlackShade5Color),
                            ),
                            SizedBox(height: getHeight(24)),
                            const Divider(color: kGreyShade14Color, height: 0),
                          ],
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomButton(
            height: 50,
            width: 145,
            textSize: 16,
            title: 'Decline Offer',
            onTap: () {}),
      ),
    );
  }

  Widget _buildRatingBar(int rating, int count) {
    return Padding(
      padding: EdgeInsets.only(bottom: getHeight(5)),
      child: Row(
        children: [
          Text(
            '$rating',
            style: AppStyles.greyTextStyle().copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: kGreyShade20Color),
          ),
          SizedBox(width: getWidth(8)),
          SizedBox(
            width: getWidth(93),
            child: LinearProgressIndicator(
              value: renter.customerData[0]["reviews"].length == 0
                  ? 0
                  : count / renter.customerData[0]["reviews"].length,
              backgroundColor: kLightOrangeColor,
              color: kOrangeShadeColor,
              minHeight: getHeight(4),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
