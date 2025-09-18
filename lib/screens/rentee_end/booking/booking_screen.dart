import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/rentee_end/booking/booking_done_screen.dart';
import 'package:rental_app/screens/rentee_end/booking/controller/booking_controller.dart';
import 'package:rental_app/screens/rentee_end/booking/review_dialog.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final BookingController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getBookings();
    controller.getRequests();
  }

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
                  fillColor: kGreyShade8Color,
                  borderColor: kGreyShade8Color,
                  borderRadius: 8,
                  prefix: Icon(
                    Icons.search,
                    color: kGreyShade7Color.withOpacity(0.7),
                  ),
                  onChanged: controller.searchProductsByName,
                  controller: TextEditingController(),
                ),
                SizedBox(height: getHeight(30)),
                Container(
                  decoration: BoxDecoration(
                      color: kGreyShade8Color,
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 171,
                              title: "Requests",
                              onTap: controller.showRequestsProducts,
                              colors: controller.isRequestsSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade8Color, kGreyShade8Color],
                              textColor: controller.isRequestsSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 171,
                              title: "Active",
                              onTap: controller.showActiveProducts, // FIXED
                              colors: controller.isActiveSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade8Color, kGreyShade8Color],
                              textColor: controller.isActiveSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 171,
                              title: "Past Booking",
                              onTap: controller.showPastProducts, // FIXED
                              colors: controller.isCompletedSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade8Color, kGreyShade8Color],
                              textColor: controller.isCompletedSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: getHeight(30)),
                Obx(() {
                  if (controller.isRequestsSelected.value) {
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
                                SizedBox(height: getHeight(10)),
                                Container(
                                  width: getWidth(343),
                                  margin:
                                      EdgeInsets.only(bottom: getHeight(16)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(20),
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
                                                right: getWidth(35),
                                                left: getWidth(10)),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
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
                                                SizedBox(height: getHeight(4)),
                                                SizedBox(
                                                  width: getWidth(140),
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
                                                //                 SizedBox(height: getHeight(10),),
                                                // CustomButton(
                                                //   height: 30,
                                                //   width: 80,
                                                //   colors: const [
                                                //     kPrimaryColor,
                                                //     kPrimaryColor,
                                                //   ],
                                                //   textSize: 14,
                                                //   title: 'Chat',
                                                //   onTap: () {
                                                //     Get.toNamed(kChatDetailScreenRoute,
                                                //         arguments: {
                                                //           'id': booking.customerData[0]["_id"],
                                                //           'name': booking.customerData[0]["name"],
                                                //           'imageUrl': booking.customerData[0]["profilePicture"],
                                                //         });
                                                //   },
                                                // )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: getHeight(15)),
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
                    if (controller.isLoading.value) {
                      return const Expanded(
                        child: Center(
                            child: CircularProgressIndicator(
                          color: kPrimaryColor,
                        )),
                      );
                    }
                    if (controller.filteredBookings.isEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(
                            "No bookings available",
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontSize: 16.sp),
                          ),
                        ),
                      );
                    }

                    return Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: controller.filteredBookings.length,
                        itemBuilder: (context, index) {
                          final booking = controller.filteredBookings[index];
                          return Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.toNamed(kRenterDetailScreenRoute,
                                      arguments: booking.renter.userId);
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(kShopIcon,
                                            height: getHeight(24),
                                            width: getWidth(24),
                                            color: kBlackShadeColor),
                                        SizedBox(width: getWidth(9)),
                                        Text(booking.renter.name,
                                            style: AppStyles.blackTextStyle()
                                                .copyWith(
                                                    fontSize: 13.sp,
                                                    fontWeight: FontWeight.w600,
                                                    fontFamily:
                                                        'ClashDisplay')),
                                      ],
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Get.toNamed(kChatDetailScreenRoute,
                                            arguments: {
                                              'id': booking.renter.userId,
                                              'name': booking.renter.name,
                                              'imageUrl': booking.renter.image,
                                            });
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            right: getWidth(10)),
                                        child: CircleAvatar(
                                          backgroundColor: kPrimaryColor,
                                          radius: 15.sp,
                                          child: Center(
                                            child: Image.asset(kChat1Icon,
                                                color: kWhiteColor,
                                                width: getWidth(15)),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: getHeight(10)),
                              Container(
                                width: getWidth(343),
                                height: getHeight(128),
                                margin: EdgeInsets.only(bottom: getHeight(16)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: getWidth(20),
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
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Center(
                                      child: Image.network(
                                        booking.request.product.images
                                                    ?.isNotEmpty ==
                                                true
                                            ? booking.request.product.images![0]
                                            : '',
                                        height: getHeight(90),
                                        width: getWidth(90),
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                const Icon(Icons.image),
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.only(left: getWidth(20)),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(booking.request.product.name,
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 16.sp,
                                                      fontFamily:
                                                          'SFProDisplay')),
                                          SizedBox(height: getHeight(4)),
                                          SizedBox(
                                            width: getWidth(190),
                                            child: Text(
                                                booking.request.product
                                                        .location ??
                                                    "",
                                                maxLines: 1,
                                                style:
                                                    AppStyles.greyTextStyle()
                                                        .copyWith(
                                                            fontSize: 13.sp,
                                                            fontFamily:
                                                                'SFProDisplay',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis)),
                                          ),
                                          SizedBox(height: getHeight(15)),
                                          Row(children: [
                                            _buildStatusButton(
                                                context, booking),
                                            SizedBox(
                                              width: getWidth(10),
                                            ),
                                            if (booking.status == "started" ||
                                                booking.status ==
                                                    'started-by-rentee' ||
                                                booking.status == 'rentout')
                                              CustomButton(
                                                height: 30,
                                                width: 80,
                                                colors: const [
                                                  kPrimaryColor,
                                                  kPrimaryColor,
                                                ],
                                                textSize: 14,
                                                title: 'Extend',
                                                onTap: () {
                                                  Get.toNamed(
                                                    kExtendBookingScreenRoute,
                                                    arguments: booking,
                                                  );
                                                },
                                              )
                                          ]),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  }
                }),
              ],
            ),
          ),
          Positioned(
            bottom: getHeight(16),
            right: 0,
            child: Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () {
                  Get.toNamed(kCustomerSupportScreenRoute);
                },
                child: Image.asset(
                  kSupportIcon,
                  height: getHeight(82),
                  width: getWidth(99),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusButton(BuildContext context, Booking booking) {
    if (booking.status == 'returned') {
      return const SizedBox.shrink();
    }

    if (booking.status == 'completed') {
      return CustomButton(
        height: 30,
        width: 80,
        colors: const [kPrimaryColor, kPrimaryColor],
        textSize: 14,
        title: 'Review',
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => ReviewDialog(
              renterId: booking.renter.userId,
            ),
          );
        },
      );
    }
    if (booking.status == 'ready') {
      return CustomButton(
        height: 30,
        width: 90,
        colors: const [
          kPrimaryColor,
          kPrimaryColor,
        ],
        textSize: 14,
        title: 'Start Rental',
        onTap: () {
          continueRenteeStartDialog(context, booking);
        },
      );
    }

    if (booking.status == 'rentout' ||
        booking.status == 'started-by-rentee' ||
        booking.status == 'started' ||
        booking.status == 'ended-by-renter') {
      if (booking.request.dates.isEmpty) {
        return CustomButton(
          height: 30,
          width: 80,
          colors: [
            kPrimaryColor.withOpacity(0.4),
            kPrimaryColor.withOpacity(0.4),
          ],
          textSize: 14,
          title: 'End Rental',
          onTap: () {
            showCustomSnackbar("Error", "Booking dates are missing.");
          },
        );
      }

      final parsedDates = booking.request.dates.map((dateString) {
        return DateFormat("yyyy-MM-dd").parse(dateString);
      }).toList()
        ..sort();

      final DateTime lastDate = parsedDates.last;
      final DateTime now = DateTime.now();
      final DateTime today = DateTime(now.year, now.month, now.day);

      final bool canReturnToday = !today.isBefore(lastDate);
      final bool isRentOutAndCanReturn =
          (booking.status == 'ended-by-renter' && canReturnToday);
      final bool isEnabled = isRentOutAndCanReturn;

      final List<Color> buttonColors = isEnabled
          ? [kPrimaryColor, kPrimaryColor]
          : [kPrimaryColor.withOpacity(0.4), kPrimaryColor.withOpacity(0.4)];

      return CustomButton(
        height: 30,
        width: 80,
        colors: buttonColors,
        textSize: 14,
        title: 'End Rental',
        onTap: () {
          if (!isEnabled) {
            if (booking.status == 'started-by-rentee') {
              showCustomSnackbar(
                "Error",
                "Booking is not started by renter yet",
              );
              return;
            } else if (booking.status == 'started') {
              showCustomSnackbar(
                "Not Allowed",
                "You cannot return until the renter ends the period",
              );
              return;
            } else {
              showCustomSnackbar(
                "Return Not Allowed",
                "You can only return on or after the last booking date.",
              );
            }
            return;
          }
          damageOrNoDamageDialog(context, booking);
        },
      );
    }
    return const SizedBox.shrink();
  }

  Future<dynamic> continueRenteeStartDialog(
      BuildContext context, Booking booking) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Are You at the Pickup Spot?',
            textAlign: TextAlign.center,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please only press "Continue" once you have reached the agreed pickup location with the Renter.',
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
                idConfirmationDialog(context, booking);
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

  Future<dynamic> idConfirmationDialog(BuildContext context, Booking booking) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Identity Verification Required',
            style: AppStyles.blackTextStyle().copyWith(fontSize: 17.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please show your ID (Driver\'s License) to the Renter for verification. This is required before the rental can begin.',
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
                uplaodImagesRenteeDialog(context, booking, false, true);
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
      BuildContext context, Booking booking, bool isDamaged, bool isBefore) {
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
                        } else if (isBefore) {
                          await controller.startBooking(booking.id, context,
                              "started-by-rentee", true, isDamaged, booking);

                          Get.to(() =>
                              const RentalStartedScreen(isCustomer: true));
                          return;
                        } else {
                          await controller.startBooking(booking.id, context,
                              "completed", false, isDamaged, booking);
                          if (isDamaged) {
                            Get.back();
                            showCustomSnackbar("Item Damaged",
                                "Rental period ended by the renter, please discuss the damage with the renter");
                            Get.toNamed(kChatDetailScreenRoute, arguments: {
                              'id': booking.renter.userId,
                              'name': booking.renter.name,
                              'imageUrl': booking.renter.image,
                            });
                            return;
                          } else {
                            Get.back();
                            showCustomSnackbar("Success",
                                "Rental period completed successfully, please share your experience with us",
                                backgroundColor: Colors.green);
                          }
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

  Future<dynamic> damageOrNoDamageDialog(
      BuildContext context, Booking booking) {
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
                    uplaodImagesRenteeDialog(context, booking, true, false);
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

  Future<dynamic> noDamageDialog(BuildContext context, Booking booking) {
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
                uplaodImagesRenteeDialog(context, booking, false, false);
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
}
