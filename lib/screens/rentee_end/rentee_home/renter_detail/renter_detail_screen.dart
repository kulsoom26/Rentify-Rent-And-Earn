import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/screens/rentee_end/single_product_detail/controller/product_detail_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RenterDetailScreen extends StatefulWidget {
  const RenterDetailScreen({super.key});

  @override
  State<RenterDetailScreen> createState() => _RenterDetailScreenState();
}

class _RenterDetailScreenState extends State<RenterDetailScreen> {
  final String id = Get.arguments;
  final ProductDetailController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getRenterDetails(id: id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppbar(
            title: "Renter Profile",
            textColor: kBlackColor,
            onBackButtonTap: () {
              Get.back();
            }),
        body: Obx(
          () => controller.isLoadingRenter.value
              ? const Center(
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  ),
                )
              : controller.isErrorRenter.value
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            controller.errorMessageRenter.value,
                            style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 16.sp, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: getHeight(10)),
                          IconButton(
                            onPressed: () {
                              controller.getRenterDetails(id: id);
                            },
                            icon: const Icon(Icons.replay_outlined),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                        child: Column(
                          children: [
                            SizedBox(height: getHeight(25)),
                            controller.renter.value.profilePicture != ""
                                ? CachedNetworkImage(
                                    imageUrl:
                                        controller.renter.value.profilePicture,
                                    placeholder: (context, url) => CircleAvatar(
                                        radius: getWidth(50),
                                        backgroundImage: AssetImage(kDummy)
                                            as ImageProvider),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                    imageBuilder: (context, imageProvider) =>
                                        CircleAvatar(
                                      radius: getWidth(50),
                                      backgroundImage: NetworkImage(controller
                                          .renter.value.profilePicture),
                                    ),
                                  )
                                : CircleAvatar(
                                    radius: getWidth(50),
                                    backgroundImage: AssetImage(kProfile1Image)
                                        as ImageProvider,
                                  ),
                            SizedBox(height: getHeight(10)),
                            Text(
                              controller.renter.value.name,
                              style: GoogleFonts.mulish(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: kSecondaryColor),
                            ),
                            SizedBox(height: getHeight(10)),
                            Text(
                              controller.renter.value.bio,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.mulish(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: kSecondaryColor),
                            ),
                            SizedBox(height: getHeight(10)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      color: kGreyShade20Color,
                                      size: 16.sp,
                                    ),
                                    SizedBox(width: getWidth(6)),
                                    SizedBox(
                                      width: getWidth(300),
                                      child: Text(
                                        controller.renter.value.location,
                                        textAlign: TextAlign.center,
                                        style: AppStyles.greyTextStyle().copyWith(
                                            fontSize: 15.sp,
                                            color: kGreyShade20Color),
                                      ),
                                    ),
                                  ],
                                ),
                                //SizedBox(width: getWidth(12)),
                                // Row(
                                //   children: [
                                //     Icon(
                                //       Icons.calendar_month,
                                //       color: kGreyShade20Color,
                                //       size: 16.sp,
                                //     ),
                                //     SizedBox(width: getWidth(6)),
                                //     Text(
                                //       'Joined November 2010',
                                //       style: AppStyles.greyTextStyle().copyWith(
                                //           fontSize: 15.sp,
                                //           color: kGreyShade20Color),
                                //     ),
                                //   ],
                                // ),
                              ],
                            ),
                            SizedBox(height: getHeight(10)),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(24),
                                  vertical: getHeight(24)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        (controller.renter.value
                                                    .averageRating !=
                                                null
                                            ? controller
                                                .renter.value.averageRating!
                                                .toStringAsFixed(1)
                                            : '0'),
                                        style:
                                            AppStyles.blackTextStyle().copyWith(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w700,
                                          color: kSecondaryColor,
                                        ),
                                      ),
                                      SizedBox(height: getHeight(8)),
                                      Row(
                                        children: List.generate(5, (index) {
                                          double rating = controller
                                                  .renter.value.averageRating ??
                                              0;
                                          return Icon(
                                            index < rating.round()
                                                ? Icons.star
                                                : Icons.star_border,
                                            color: kOrangeColor,
                                            size: 22.sp,
                                          );
                                        }),
                                      ),
                                      SizedBox(height: getHeight(8)),
                                      Text(
                                        "Based on ${controller.renter.value.reviews.length} review",
                                        style: AppStyles.greyTextStyle()
                                            .copyWith(
                                                fontSize: 13.sp,
                                                color: kGreyShade20Color,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildRatingBar(
                                          5,
                                          controller.renter.value.reviews
                                              .where((comment) =>
                                                  comment.rating == 5)
                                              .length),
                                      _buildRatingBar(
                                          4,
                                          controller.renter.value.reviews
                                              .where((comment) =>
                                                  comment.rating == 4)
                                              .length),
                                      _buildRatingBar(
                                          3,
                                          controller.renter.value.reviews
                                              .where((comment) =>
                                                  comment.rating == 3)
                                              .length),
                                      _buildRatingBar(
                                          2,
                                          controller.renter.value.reviews
                                              .where((comment) =>
                                                  comment.rating == 2)
                                              .length),
                                      _buildRatingBar(
                                          1,
                                          controller.renter.value.reviews
                                              .where((comment) =>
                                                  comment.rating == 1)
                                              .length),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: getHeight(8)),
                            controller.renter.value.reviews.isEmpty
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
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount:
                                        controller.renter.value.reviews.length,
                                    itemBuilder: (context, index) {
                                      final comment = controller
                                          .renter.value.reviews[index];
                                      return Padding(
                                        padding: EdgeInsets.only(
                                            bottom: getHeight(16)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: getWidth(18),
                                                  backgroundImage: comment
                                                          .userImage.isEmpty
                                                      ? AssetImage(kDummy)
                                                      : NetworkImage(
                                                          comment.userImage),
                                                ),
                                                SizedBox(width: getWidth(8)),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      comment.userName,
                                                      style: GoogleFonts.mulish(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color:
                                                              kBlackShade5Color),
                                                    ),
                                                    Row(
                                                      children: [
                                                        Row(
                                                          children:
                                                              List.generate(5,
                                                                  (index) {
                                                            return Icon(
                                                              index <
                                                                      comment
                                                                          .rating
                                                                          .round()
                                                                  ? Icons.star
                                                                  : Icons
                                                                      .star_border,
                                                              color:
                                                                  kOrangeShadeColor,
                                                              size: 16.sp,
                                                            );
                                                          }),
                                                        ),
                                                        SizedBox(
                                                            width: getWidth(4)),
                                                        // Text(
                                                        //   timeago.format(
                                                        //       comment.time),
                                                        //   style: GoogleFonts.mulish(
                                                        //       fontSize: 14.sp,
                                                        //       fontWeight:
                                                        //           FontWeight
                                                        //               .w500,
                                                        //       color:
                                                        //           kBlackShade5Color),
                                                        // ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: getHeight(12)),
                                            Text(
                                              comment.comment,
                                              style: AppStyles.greyTextStyle()
                                                  .copyWith(
                                                      fontSize: 14.sp,
                                                      fontFamily:
                                                          'SFProDisplay',
                                                      color: kBlackShade5Color),
                                            ),
                                            SizedBox(height: getHeight(24)),
                                            const Divider(
                                                color: kGreyShade14Color,
                                                height: 0),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                          ],
                        ),
                      ),
                    ),
        ));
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
              value: controller.renter.value.reviews.isNotEmpty
                  ? count / controller.renter.value.reviews.length
                  : 0.0,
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
