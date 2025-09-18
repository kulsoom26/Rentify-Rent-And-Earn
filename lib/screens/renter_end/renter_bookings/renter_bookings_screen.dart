import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/review_dialog_rentee.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RenterBookingsScreen extends StatelessWidget {
  RenterBookingsScreen({super.key});

  final RenterBookingsController controller =
      Get.put(RenterBookingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(60)),
                CustomTextField(
                  height: 48,
                  hintText: "Search here",
                  hintColor: kGreyShade7Color.withOpacity(0.7),
                  fillColor: kGreyShade13Color,
                  borderColor: kGreyShade13Color,
                  borderRadius: 8,
                  prefix: Icon(
                    Icons.search,
                    color: kGreyShade7Color.withOpacity(0.7),
                  ),
                  onChanged: controller.searchByName,
                  controller: TextEditingController(),
                ),
                SizedBox(height: getHeight(24)),
                Container(
                  decoration: BoxDecoration(
                      color: kGreyShade2Color,
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 114,
                              title: "Upcoming",
                              onTap: controller.showUpcomingBookings,
                              colors: controller.isUpcomingSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade2Color, kGreyShade2Color],
                              textColor: controller.isUpcomingSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 114,
                              title: "Extension",
                              onTap: controller.showExtensionBookings,
                              colors: controller.isExtensionSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade2Color, kGreyShade2Color],
                              textColor: controller.isExtensionSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 114,
                              title: "Active",
                              onTap: controller.showActiveBookings,
                              colors: controller.isActiveSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade2Color, kGreyShade2Color],
                              textColor: controller.isActiveSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                      Expanded(
                        child: Obx(
                          () => CustomButton(
                            height: 38,
                            width: 114,
                            title: "Past",
                            onTap: controller.showPastBookings,
                            colors: !controller.isUpcomingSelected.value &&
                                    !controller.isActiveSelected.value &&
                                    !controller.isExtensionSelected.value
                                ? [kPrimaryColor, kPrimaryColor]
                                : [kGreyShade2Color, kGreyShade2Color],
                            textColor: !controller.isUpcomingSelected.value &&
                                    !controller.isActiveSelected.value &&
                                    !controller.isExtensionSelected.value
                                ? kWhiteColor
                                : kGreyShade12Color,
                            textSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: getHeight(26)),
                Obx(() {
                  if (controller.isUpcomingSelected.value) {
                    return Obx(() {
                      if (controller.isLoadingRequests.value) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (controller.filteredBookings1.isEmpty) {
                        return Center(
                          child: Text(
                            "No requests available",
                            style: AppStyles.greyTextStyle()
                                .copyWith(fontSize: 16.sp),
                          ),
                        );
                      }

                      return Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: controller.filteredBookings1.length,
                          itemBuilder: (context, index) {
                            final booking = controller.filteredBookings1[index];
                            final totalPrice = booking.productData[0]
                                    ['priceTotal'] *
                                booking.dates.length;
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Get.toNamed(kRenteeDetailScreenRoute,
                                        arguments: booking);
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          booking.customerData[0]
                                                      ["profilePicture"] ==
                                                  ''
                                              ? Image.asset(kShopIcon,
                                                  height: getHeight(24),
                                                  width: getWidth(24),
                                                  color: kBlackShadeColor)
                                              : ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Image.network(
                                                    booking.customerData[0]
                                                        ["profilePicture"],
                                                    height: getHeight(24),
                                                    width: getWidth(24),
                                                  ),
                                                ),
                                          SizedBox(width: getWidth(9)),
                                          Text(
                                              booking.customerData[0]["name"] ??
                                                  '',
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontFamily:
                                                          'ClashDisplay')),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.star,
                                              size: 16.sp, color: kOrangeColor),
                                          SizedBox(width: getWidth(5)),
                                          Text(
                                              booking.customerData[0]
                                                      ["averageRating"]
                                                  .toString(),
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'SFProDisplay')),
                                          SizedBox(width: getWidth(3)),
                                          Text(
                                              '(${booking.customerData[0]["totalReviews"]})',
                                              style: AppStyles.greyTextStyle()
                                                  .copyWith(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'SFProDisplay')),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: getHeight(10)),
                                Container(
                                  width: getWidth(343),
                                  height: getHeight(184),
                                  margin:
                                      EdgeInsets.only(bottom: getHeight(16)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(10),
                                      vertical: getHeight(12)),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: kPrimaryColor.withOpacity(0.05),
                                        blurRadius: 3.2,
                                        spreadRadius: 0,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            child: Image.network(
                                              booking.productData[0]["images"]
                                                  [0],
                                              height: getHeight(90),
                                              width: getWidth(90),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: getWidth(10)),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                        booking.productData[0]
                                                            ["name"],
                                                        style: AppStyles
                                                                .blackTextStyle()
                                                            .copyWith(
                                                                fontSize: 16.sp,
                                                                fontFamily:
                                                                    'SFProDisplay')),
                                                    SizedBox(
                                                      width: getWidth(120),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Get.toNamed(
                                                            kChatDetailScreenRoute,
                                                            arguments: {
                                                              'id': booking
                                                                      .customerData[
                                                                  0]["_id"],
                                                              'name': booking
                                                                      .customerData[
                                                                  0]["name"],
                                                              'imageUrl': booking
                                                                      .customerData[0]
                                                                  [
                                                                  "profilePicture"],
                                                            });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                right: getWidth(
                                                                    10)),
                                                        child: CircleAvatar(
                                                          backgroundColor:
                                                              kPrimaryColor,
                                                          radius: 15.sp,
                                                          child: Center(
                                                            child: Image.asset(
                                                                kChat1Icon,
                                                                color:
                                                                    kWhiteColor,
                                                                width: getWidth(
                                                                    15)),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(height: getHeight(4)),
                                                SizedBox(
                                                  width: getWidth(160),
                                                  child: Text(
                                                    booking.productData[0]
                                                        ["location"],
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: AppStyles
                                                            .greyTextStyle()
                                                        .copyWith(
                                                      fontSize: 14.sp,
                                                      fontFamily:
                                                          'SFProDisplay',
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: getHeight(15)),
                                                Text('\$$totalPrice',
                                                    style: AppStyles
                                                            .blackTextStyle()
                                                        .copyWith(
                                                            fontSize: 18.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontFamily:
                                                                'ClashDisplay')),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: getHeight(15)),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Obx(() => controller.isLoading.value
                                              ? const CircularProgressIndicator()
                                              : CustomButton(
                                                  height: 50,
                                                  width: 145,
                                                  colors: const [
                                                    kGreyShade8Color,
                                                    kGreyShade8Color
                                                  ],
                                                  textSize: 16,
                                                  title: 'Decline',
                                                  textColor: kPrimaryColor,
                                                  onTap: () {
                                                    controller.declineRequest(
                                                        booking.id!);
                                                  })),
                                          CustomButton(
                                              height: 50,
                                              width: 145,
                                              textSize: 16,
                                              title: 'Accept',
                                              onTap: () {
                                                Get.toNamed(
                                                    kRenterConfirmBookingScreenRoute,
                                                    arguments: booking);
                                              }),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    });
                  } else if (controller.isExtensionSelected.value) {
                    return Obx(() {
                      if (controller.isLoadingExtensionRequests.value) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (controller.filteredBookings2.isEmpty) {
                        return Center(
                          child: Text(
                            "No requests available",
                            style: AppStyles.greyTextStyle()
                                .copyWith(fontSize: 16.sp),
                          ),
                        );
                      }

                      return Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: controller.filteredBookings2.length,
                          itemBuilder: (context, index) {
                            final bookingExtension =
                                controller.filteredBookings2[index];
                            final customer = bookingExtension.customer;
                            final product = bookingExtension.product;

                            final profilePic = customer?.profilePic ?? '';
                            final customerName = customer?.name ?? '';
                            final averageRating = customer!.reviews.isNotEmpty
                                ? (customer.reviews.length / 5)
                                : 0;
                            final totalReviews = customer.reviews.length;

                            final productImages = product?.images ?? [];
                            final productName = product?.name ?? '';
                            final productLocation = product?.location ?? '';
                            final rent = bookingExtension.rent;

                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    // Get.toNamed(kRenteeDetailScreenRoute,
                                    //     arguments: bookingExtension);
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          if (profilePic.isEmpty)
                                            Image.asset(
                                              kShopIcon,
                                              height: getHeight(24),
                                              width: getWidth(24),
                                              color: kBlackShadeColor,
                                            )
                                          else
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.network(
                                                profilePic,
                                                height: getHeight(24),
                                                width: getWidth(24),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          SizedBox(width: getWidth(9)),
                                          Text(
                                            customerName,
                                            style: AppStyles.blackTextStyle()
                                                .copyWith(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: 'ClashDisplay',
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.star,
                                              size: 16.sp, color: kOrangeColor),
                                          SizedBox(width: getWidth(5)),
                                          Text(
                                            averageRating.toString(),
                                            style: AppStyles.blackTextStyle()
                                                .copyWith(
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'SFProDisplay',
                                            ),
                                          ),
                                          SizedBox(width: getWidth(3)),
                                          Text(
                                            '($totalReviews)',
                                            style: AppStyles.greyTextStyle()
                                                .copyWith(
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'SFProDisplay',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: getHeight(10)),
                                Container(
                                  width: getWidth(343),
                                  height: getHeight(184),
                                  margin:
                                      EdgeInsets.only(bottom: getHeight(16)),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: getWidth(10),
                                    vertical: getHeight(12),
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: kPrimaryColor.withOpacity(0.05),
                                        blurRadius: 3.2,
                                        spreadRadius: 0,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            child: Image.network(
                                              productImages.isNotEmpty
                                                  ? productImages.first
                                                  : kShopIcon,
                                              height: getHeight(90),
                                              width: getWidth(90),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: getWidth(10),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(productName,
                                                        style: AppStyles
                                                                .blackTextStyle()
                                                            .copyWith(
                                                                fontSize: 16.sp,
                                                                fontFamily:
                                                                    'SFProDisplay')),
                                                    SizedBox(
                                                      width: getWidth(120),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Get.toNamed(
                                                            kChatDetailScreenRoute,
                                                            arguments: {
                                                              'id': customer
                                                                  .userId,
                                                              'name':
                                                                  customerName,
                                                              'imageUrl':
                                                                  profilePic,
                                                            });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                right: getWidth(
                                                                    10)),
                                                        child: CircleAvatar(
                                                          backgroundColor:
                                                              kPrimaryColor,
                                                          radius: 15.sp,
                                                          child: Center(
                                                            child: Image.asset(
                                                                kChat1Icon,
                                                                color:
                                                                    kWhiteColor,
                                                                width: getWidth(
                                                                    15)),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(height: getHeight(4)),
                                                SizedBox(
                                                  width: getWidth(160),
                                                  child: Text(
                                                    productLocation,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: AppStyles
                                                            .greyTextStyle()
                                                        .copyWith(
                                                      fontSize: 14.sp,
                                                      fontFamily:
                                                          'SFProDisplay',
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: getHeight(15)),
                                                Text(
                                                  '\$$rent',
                                                  style:
                                                      AppStyles.blackTextStyle()
                                                          .copyWith(
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w600,
                                                    fontFamily: 'ClashDisplay',
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: getHeight(15)),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Obx(() => controller
                                                  .isDeclineExt.value
                                              ? const CircularProgressIndicator()
                                              : CustomButton(
                                                  height: 50,
                                                  width: 145,
                                                  colors: const [
                                                    kGreyShade8Color,
                                                    kGreyShade8Color
                                                  ],
                                                  textSize: 16,
                                                  title: 'Decline',
                                                  textColor: kPrimaryColor,
                                                  onTap: () {
                                                    controller
                                                        .declineExtRequest(
                                                            bookingExtension
                                                                .id!);
                                                  },
                                                )),
                                          Obx(
                                            () => controller.isAcceptExt.value
                                                ? const CircularProgressIndicator()
                                                : CustomButton(
                                                    height: 50,
                                                    width: 145,
                                                    textSize: 16,
                                                    title: 'Accept',
                                                    onTap: () {
                                                      controller
                                                          .acceptExtRequest(
                                                              bookingExtension
                                                                  .id!,
                                                              context,
                                                              bookingExtension
                                                                  .rent);
                                                    },
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    });
                  } else {
                    return Obx(() {
                      if (controller.isLoadingBookings.value) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (controller.filteredBookings.isEmpty) {
                        return Center(
                          child: Text(
                            "No bookings available",
                            style: AppStyles.greyTextStyle()
                                .copyWith(fontSize: 16.sp),
                          ),
                        );
                      }

                      return Expanded(
                        child: ListView.builder(
                          padding:
                              EdgeInsets.symmetric(vertical: getHeight(10)),
                          itemCount: controller.filteredBookings.length,
                          itemBuilder: (context, index) {
                            final booking = controller.filteredBookings[index];
                            final totalPrice = booking.productData[0]
                                    ['priceTotal'] *
                                booking.dates.length;
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Get.toNamed(kRenteeDetailScreenRoute2,
                                        arguments: booking);
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          booking.customerData[0]
                                                      ["profilePicture"] ==
                                                  ''
                                              ? Image.asset(kShopIcon,
                                                  height: getHeight(24),
                                                  width: getWidth(24),
                                                  color: kBlackShadeColor)
                                              : ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Image.network(
                                                    booking.customerData[0]
                                                        ["profilePicture"],
                                                    height: getHeight(24),
                                                    width: getWidth(24),
                                                  ),
                                                ),
                                          SizedBox(width: getWidth(9)),
                                          Text(
                                              booking.customerData[0]["name"] ??
                                                  '',
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontFamily:
                                                          'ClashDisplay')),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.star,
                                              size: 16.sp, color: kOrangeColor),
                                          SizedBox(width: getWidth(5)),
                                          Text(
                                              booking.customerData[0]
                                                      ["averageRating"]
                                                  .toString(),
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'SFProDisplay')),
                                          SizedBox(width: getWidth(3)),
                                          Text(
                                              '(${booking.customerData[0]["totalReviews"]})',
                                              style: AppStyles.greyTextStyle()
                                                  .copyWith(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'SFProDisplay')),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: getHeight(10)),
                                Container(
                                  width: getWidth(343),
                                  margin:
                                      EdgeInsets.only(bottom: getHeight(16)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(10),
                                      vertical: getHeight(12)),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: kPrimaryColor.withOpacity(0.05),
                                        blurRadius: 3.2,
                                        spreadRadius: 0,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            child: Image.network(
                                              booking.productData[0]["images"]
                                                  [0],
                                              height: getHeight(90),
                                              width: getWidth(90),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: getWidth(10)),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                        booking.productData[0]
                                                            ["name"],
                                                        style: AppStyles
                                                                .blackTextStyle()
                                                            .copyWith(
                                                                fontSize: 16.sp,
                                                                fontFamily:
                                                                    'SFProDisplay')),
                                                    SizedBox(
                                                      width: getWidth(120),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Get.toNamed(
                                                            kChatDetailScreenRoute,
                                                            arguments: {
                                                              'id': booking
                                                                      .customerData[
                                                                  0]["_id"],
                                                              'name': booking
                                                                      .customerData[
                                                                  0]["name"],
                                                              'imageUrl': booking
                                                                      .customerData[0]
                                                                  [
                                                                  "profilePicture"],
                                                            });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                right: getWidth(
                                                                    10)),
                                                        child: CircleAvatar(
                                                          backgroundColor:
                                                              kPrimaryColor,
                                                          radius: 15.sp,
                                                          child: Center(
                                                            child: Image.asset(
                                                                kChat1Icon,
                                                                color:
                                                                    kWhiteColor,
                                                                width: getWidth(
                                                                    15)),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(height: getHeight(4)),
                                                SizedBox(
                                                  width: getWidth(160),
                                                  child: Text(
                                                    booking.productData[0]
                                                        ["location"],
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: AppStyles
                                                            .greyTextStyle()
                                                        .copyWith(
                                                      fontSize: 14.sp,
                                                      fontFamily:
                                                          'SFProDisplay',
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: getHeight(15)),
                                                Text('\$$totalPrice',
                                                    style: AppStyles
                                                            .blackTextStyle()
                                                        .copyWith(
                                                            fontSize: 18.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontFamily:
                                                                'ClashDisplay')),
                                                SizedBox(height: getHeight(15)),
                                                // if (booking.status != 'rentout')
                                                Builder(
                                                  builder: (context) {
                                                    bool isReleaseAllowed =
                                                        true;
                                                    if (booking.status ==
                                                            'started' &&
                                                        booking
                                                            .dates.isNotEmpty) {
                                                      DateTime lastBookingDate =
                                                          DateTime.parse(booking
                                                                  .dates.last)
                                                              .toLocal();
                                                      DateTime now =
                                                          DateTime.now();
                                                      DateTime today = DateTime(
                                                          now.year,
                                                          now.month,
                                                          now.day);
                                                      DateTime lastDate =
                                                          DateTime(
                                                              lastBookingDate
                                                                  .year,
                                                              lastBookingDate
                                                                  .month,
                                                              lastBookingDate
                                                                  .day);
                                                      isReleaseAllowed =
                                                          today == lastDate;
                                                    }

                                                    return CustomButton(
                                                      height: 36,
                                                      width: 80,
                                                      colors: ((booking.status ==
                                                                      'started' &&
                                                                  !isReleaseAllowed) ||
                                                              booking.status ==
                                                                  'ended-by-renter')
                                                          ? [
                                                              kPrimaryColor
                                                                  .withOpacity(
                                                                      0.4),
                                                              kPrimaryColor
                                                                  .withOpacity(
                                                                      0.4)
                                                            ]
                                                          : [
                                                              kPrimaryColor,
                                                              kPrimaryColor
                                                            ],
                                                      textSize: 14,
                                                      title: (booking.status ==
                                                                  'ready' ||
                                                              booking.status ==
                                                                  'started-by-rentee')
                                                          ? 'Start Rental'
                                                          : (booking.status ==
                                                                  'started')
                                                              ? 'End Rental'
                                                              : booking.status ==
                                                                      'returned'
                                                                  ? "Confirm Return"
                                                                  : 'Review',
                                                      onTap: () {
                                                        if (booking.status ==
                                                            'ready') {
                                                          waitUntilRenteeStartDialog(
                                                              context);
                                                          return;
                                                        }
                                                        if (booking.status ==
                                                            'started-by-rentee') {
                                                          continueToVerifyID(
                                                              context, booking);
                                                          return;
                                                        }
                                                        if (booking.status ==
                                                            'started') {
                                                          if (isReleaseAllowed) {
                                                            damageOrNoDamageDialog(
                                                                context,
                                                                booking);
                                                            return;
                                                          } else {
                                                            showCustomSnackbar(
                                                                "Release Alert",
                                                                "End rental not allowed until the last booking date.");
                                                            return;
                                                          }
                                                        } else if (booking
                                                                .status ==
                                                            'returned') {
                                                          Get.toNamed(
                                                              kReturnRequestScreenRoute,
                                                              arguments:
                                                                  booking);
                                                          return;
                                                        } else if (booking
                                                                .status ==
                                                            'ended-by-renter') {
                                                          showCustomSnackbar(
                                                              "Error",
                                                              'Please wait for rentee to end the rental period');
                                                          return;
                                                        } else if (booking
                                                                .status ==
                                                            'completed') {
                                                          showDialog(
                                                            context: context,
                                                            builder: (context) =>
                                                                ReviewDialog2(
                                                                    renteeId: booking
                                                                            .customerData[0]
                                                                        [
                                                                        "_id"]),
                                                          );
                                                          return;
                                                        }
                                                      },
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    });
                  }
                })
              ],
            ),
          ),
          Obx(() => controller.isActiveSelected.value
              ? Positioned(
                  bottom: getHeight(17),
                  right: getWidth(16),
                  left: getWidth(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(kCustomerSupportScreenRoute);
                        },
                        child: Image.asset(
                          kSupportIcon,
                          height: getHeight(82),
                          width: getWidth(99),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }

  Future<dynamic> waitUntilRenteeStartDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Hold On',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'The Rentee must first start the rental from their side. Please ask them to do so once you\'re both at the pickup location.',
                textAlign: TextAlign.justify,
                style: AppStyles.darkGreyTextStyle(),
              ),
            ],
          ),
          actions: [
            CustomButton(
              title: 'Agree',
              onTap: () {
                Get.back();
              },
            ),
            SizedBox(
              height: getHeight(10),
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> continueToVerifyID(
      BuildContext context, BookingRenterModel booking) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Verify Rentee\'s Identity',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please verify the Rentee\'s ID before continuing. Once you press "Continue," you will see the ID they uploaded for brief verification.',
                textAlign: TextAlign.justify,
                style: AppStyles.darkGreyTextStyle(),
              ),
            ],
          ),
          actions: [
            CustomButton(
              title: 'Continue',
              onTap: () {
                Get.back();
                verifyId(context, booking);
              },
            ),
            SizedBox(
              height: getHeight(10),
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> verifyId(BuildContext context, BookingRenterModel booking) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'ID Card',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
          ),
          actions: [
            Text(
              'Please verify that this ID matches the Rentee in person.',
              textAlign: TextAlign.center,
              style: AppStyles.darkGreyTextStyle(),
            ),
            SizedBox(
              height: getHeight(10),
            ),
            Image.network(booking.customerData[0]["drivingLicense"]),
            SizedBox(
              height: getHeight(40),
            ),
            CustomButton(
              title: 'ID Verified',
              onTap: () {
                Get.toNamed(kRentalContractScreenRoute2, arguments: {
                  'booking': booking,
                  'isRenter': true,
                });
              },
            ),
            SizedBox(
              height: getHeight(10),
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> damageOrNoDamageDialog(
      BuildContext context, BookingRenterModel booking) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Were There Any Damages?',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Were there any damages to the item aside from normal wear and tear?',
                textAlign: TextAlign.justify,
                style: AppStyles.darkGreyTextStyle(),
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                  width: getWidth(110),
                  title: 'Item Damaged',
                  colors: const [Colors.transparent, Colors.transparent],
                  borderColor: kPrimaryColor,
                  textColor: kPrimaryColor,
                  onTap: () {
                    Get.back();
                    uplaodImagesRenteeDialog(context, booking, true);
                  },
                ),
                CustomButton(
                  width: getWidth(110),
                  title: 'No Damages',
                  onTap: () {
                    Get.back();
                    noDamageDialog(context, booking);
                  },
                ),
              ],
            ),
            SizedBox(
              height: getHeight(10),
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> noDamageDialog(
      BuildContext context, BookingRenterModel booking) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'No Damages Found',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please confirm to release the item and complete the rental.',
                textAlign: TextAlign.justify,
                style: AppStyles.darkGreyTextStyle(),
              ),
            ],
          ),
          actions: [
            CustomButton(
              title: 'Release Item & End Rental',
              onTap: () {
                Get.back();
                uplaodImagesRenteeDialog(context, booking, false);
              },
            ),
            SizedBox(
              height: getHeight(10),
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> uplaodImagesRenteeDialog(
      BuildContext context, BookingRenterModel booking, bool isDamaged) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          titlePadding: EdgeInsets.only(top: 2.h),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Upload 3 to 4 Photos of the Item',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 17.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please upload photos from the following angles (Front, Back, Left Side & Right Side):',
                textAlign: TextAlign.justify,
                style: AppStyles.darkGreyTextStyle(),
              ),
            ],
          ),
          actions: [
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Attached Photos',
                style: AppStyles.darkGreyTextStyle().copyWith(fontSize: 16.sp),
              ),
            ),
            Obx(() {
              return controller.uploadImages.isEmpty
                  ? Container()
                  : SizedBox(
                      height: getHeight(112),
                      width: getWidth(300),
                      child: ListView.builder(
                        padding: EdgeInsets.only(top: getHeight(20)),
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.uploadImages.length,
                        itemBuilder: (context, index) {
                          return Padding(
                              padding: EdgeInsets.only(right: getWidth(10)),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: Builder(
                                      builder: (context) {
                                        final String path =
                                            controller.uploadImages[index];

                                        if (path.startsWith('http')) {
                                          return Image.network(
                                            path,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return const Icon(Icons.error,
                                                  color: Colors.red);
                                            },
                                          );
                                        } else {
                                          return Image.file(
                                            File(path),
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return const Icon(Icons.error,
                                                  color: Colors.red);
                                            },
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                  Positioned(
                                    top: getHeight(5),
                                    right: getWidth(5),
                                    child: InkWell(
                                      onTap: () {
                                        controller.removeImage(index);
                                      },
                                      child: CircleAvatar(
                                        radius: 10,
                                        child: Icon(
                                          Icons.close,
                                          size: 15.sp,
                                          color: kPurple1Color,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ));
                        },
                      ),
                    );
            }),
            SizedBox(height: getHeight(20)),
            InkWell(
              onTap: () {
                controller.changeImage();
              },
              child: Row(
                children: [
                  Container(
                    height: getHeight(50),
                    width: getWidth(50),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: kGreyColor)),
                    child: Center(
                      child: Image.asset(
                        kUploadIcon,
                        height: getHeight(18),
                        width: getWidth(18),
                        color: kGreyColor,
                      ),
                    ),
                  ),
                  SizedBox(width: getWidth(16)),
                  Text('Upload Photo',
                      style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 14.sp,
                      )),
                ],
              ),
            ),
            SizedBox(height: getHeight(14)),
            Obx(
              () => controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : CustomButton(
                      title: 'Continue',
                      onTap: () async {
                        if (controller.uploadImages.isEmpty ||
                            controller.uploadImages == []) {
                          showCustomSnackbar("Error",
                              'Please upload product image in order to start rental');
                          return;
                        } else {
                          await controller.startBooking(booking.id!, context,
                              "ended-by-renter", false, isDamaged, booking);
                        }
                      },
                    ),
            ),
            SizedBox(
              height: getHeight(10),
            ),
          ],
        );
      },
    );
  }
}
