import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/image_selection_dialog.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class RentalContractScreen2 extends StatefulWidget {
  const RentalContractScreen2({super.key});

  @override
  State<RentalContractScreen2> createState() => _RentalContractScreen2State();
}

class _RentalContractScreen2State extends State<RentalContractScreen2> {
  final BookingRenterModel booking = Get.arguments['booking'];
  int _currentIndex = 0;
  RenterBookingsController controller = Get.put(RenterBookingsController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getProfile();
  }

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat("MMM dd, yyyy");

    String formattedDates = booking.dates
        .map((date) => formatter.format(DateTime.parse(date)))
        .join(", ");
    double value = (booking.productData[0]["priceTotal"] as num).toDouble();

    if (booking.customerData[0]["reviews"].length == 0 ||
        booking.customerData[0]["reviews"].length == 1) {
      value *= 0.8;
    } else {
      value *= 0.5;
    }

    String priceDeposit = value.toString();

    return Scaffold(
      appBar: customAppbar(
          title: "Rental Contract",
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(26)),
            booking.productData[0]['images'].length == 0
                ? Container(
                    height: getHeight(154),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                    ),
                    child:
                        const Icon(Icons.image, size: 50, color: Colors.grey),
                  )
                : CarouselSlider(
                    options: CarouselOptions(
                      height: getHeight(154),
                      viewportFraction: 0.8,
                      enableInfiniteScroll:
                          booking.productData[0]["images"].length > 1,
                      autoPlay: booking.productData[0]["images"].length > 1,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: booking.productData[0]["images"]
                        .map<Widget>((imageUrl) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: getWidth(260),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(
                                image: NetworkImage(imageUrl.toString()),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
            SizedBox(height: getHeight(12)),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  booking.productData[0]["images"].length,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: getWidth(4)),
                    width: getWidth(6),
                    height: getHeight(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index
                          ? kPrimaryColor
                          : kGreyShade14Color,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: getHeight(12)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Agreement Date",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Set Date",
                    controller: TextEditingController(
                      text: DateFormat("MMM dd, yyyy").format(DateTime.now()),
                    ),
                    readOnly: true,
                    suffix: const Icon(
                      Icons.calendar_month,
                      color: kDarkGreyColor,
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Rentee Name",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Rentee Name",
                    controller: TextEditingController(
                        text: booking.customerData[0]["name"]),
                    readOnly: true,
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Renter Name",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Renter Name",
                    controller: controller.renterNameController,
                    readOnly: true,
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Rental Period",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Set Dates",
                    controller: TextEditingController(text: formattedDates),
                    readOnly: true,
                    suffix: const Icon(
                      Icons.calendar_month,
                      color: kDarkGreyColor,
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  // Text(
                  //   "Deposit Amount",
                  //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  // ),
                  // SizedBox(height: getHeight(8)),
                  // CustomTextField(
                  //   hintText: "Deposit Amount",
                  //   controller:
                  //       TextEditingController(text: booking.amount.toString()),
                  //   readOnly: true,
                  //   suffixText: Text(
                  //     '\$\$\$',
                  //     style: AppStyles.darkGreyTextStyle(),
                  //   ),
                  // ),
                  // SizedBox(height: getHeight(12)),
                  // Text(
                  //   "Total Rental Fee",
                  //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  // ),
                  // SizedBox(height: getHeight(8)),
                  // CustomTextField(
                  //   hintText: "Total Rental Fee",
                  //   controller:
                  //       TextEditingController(text: booking.rent.toString()),
                  //   readOnly: true,
                  //   suffixText: Text(
                  //     '\$\$\$',
                  //     style: AppStyles.darkGreyTextStyle(),
                  //   ),
                  // ),
                  // SizedBox(height: getHeight(12)),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Attach Live Product Photos",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(10)),
                  Obx(() {
                    return controller.uploadImages.isEmpty
                        ? Container()
                        : SizedBox(
                            height: getHeight(112),
                            child: ListView.builder(
                              padding: EdgeInsets.only(top: getHeight(20)),
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.uploadImages.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                    padding:
                                        EdgeInsets.only(right: getWidth(10)),
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          child: Builder(
                                            builder: (context) {
                                              final String path = controller
                                                  .uploadImages[index];

                                              if (path.startsWith('http')) {
                                                return Image.network(
                                                  path,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    return const Icon(
                                                        Icons.error,
                                                        color: Colors.red);
                                                  },
                                                );
                                              } else {
                                                return Image.file(
                                                  File(path),
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    return const Icon(
                                                        Icons.error,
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
                      showImageSourceDialog(
                        context,
                        onTapCamera: () {
                          controller.pickCamera();
                          Get.back();
                        },
                        onTapGallery: () {
                          controller.changeImage();
                          Get.back();
                        },
                      );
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
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.isAgree2.value =
                              !controller.isAgree2.value;
                        },
                        child: Obx(
                          () => Container(
                            width: getWidth(20),
                            height: getHeight(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  width: getWidth(1.5), color: kPrimaryColor),
                              color: controller.isAgree2.value
                                  ? kPrimaryColor
                                  : kPrimaryColor.withOpacity(0.2),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.check,
                                color: controller.isAgree2.value
                                    ? kWhiteColor
                                    : kPrimaryColor,
                                size: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: getWidth(10)),
                      RichText(
                        text: TextSpan(
                          text: 'I agree to the ',
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 14.sp,
                          ),
                          children: [
                            TextSpan(
                              text: 'renter’s terms and conditions',
                              style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 14.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: kPrimaryColor,
                                color: kPrimaryColor,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(kTermsAndConditionsScreenRoute);
                                },
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: getHeight(40)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
                    child: TextField(
                      controller: controller.signController,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Miama',
                        color: kBlackColor,
                        fontSize: 20.sp,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w400,
                      ),
                      decoration: const InputDecoration(
                          border: UnderlineInputBorder(
                              borderSide: BorderSide(color: kGreyShade19Color)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: kGreyShade19Color)),
                          enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: kGreyShade19Color))),
                    ),
                  ),
                  SizedBox(height: getHeight(11)),
                  Center(
                    child: Text(
                      "Sign Here",
                      style:
                          AppStyles.blackTextStyle().copyWith(fontSize: 14.sp),
                    ),
                  ),
                  SizedBox(height: getHeight(31)),
                  Obx(
                    () => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : CustomButton(
                            title: 'Submit',
                            onTap: () {
                              if (controller.signController.text.isEmpty ||
                                  !controller.isAgree2.value) {
                                showCustomSnackbar('Error',
                                    'Please provide your sign and accept to our terms and conditions');
                              } else {
                                controller.startBooking(booking.id!,context, "started", true, false,booking);
                                
                              }
                            }),
                  ),
                  SizedBox(height: getHeight(30)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 154,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[300],
        ),
      ),
    );
  }
}
