
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class RenterConfirmBookingScreen extends StatefulWidget {
  const RenterConfirmBookingScreen({super.key});

  @override
  State<RenterConfirmBookingScreen> createState() =>
      _RenterConfirmBookingScreenState();
}

class _RenterConfirmBookingScreenState
    extends State<RenterConfirmBookingScreen> {
  final RequestModelRenter booking = Get.arguments as RequestModelRenter;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat("MMM dd, yyyy");
    RenterBookingsController controller = Get.put(RenterBookingsController());

    String formattedDates = booking.dates
        .map((date) => formatter.format(DateTime.parse(date)))
        .join(", ");
    return Scaffold(
      appBar: customAppbar(title: "Confirm Booking", textColor: kBlackColor),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(26)),
            CarouselSlider(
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
              items: booking.productData[0]["images"].map<Widget>((imageUrl) {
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
            SizedBox(height: getHeight(24)),
            Center(
              child: Text(
                booking.productData[0]["name"],
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'ClashDisplay'),
              ),
            ),
            SizedBox(height: getHeight(10)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Rental Dates",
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
                    "Rental Price",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    height: 53,
                    controller: TextEditingController(
                        text: booking.productData[0]["priceTotal"].toString()),
                    hintText: "price",
                    readOnly: true,
                    suffixText: Text(
                      '\$\$\$',
                      style: AppStyles.darkGreyTextStyle(),
                    ),
                  ),
                  SizedBox(height: getHeight(5)),
                  Text(
                    "[per day]",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Deposit Amount",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Deposit Amount",
                    controller:
                        TextEditingController(text: booking.amount.toString()),
                    readOnly: true,
                    suffixText: Text(
                      '\$\$\$',
                      style: AppStyles.darkGreyTextStyle(),
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Total Rental Fee",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Total Rental Fee",
                    controller:
                        TextEditingController(text: booking.rent.toString()),
                    readOnly: true,
                    suffixText: Text(
                      '\$\$\$',
                      style: AppStyles.darkGreyTextStyle(),
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Pickup Location",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    height: 53,
                    controller: TextEditingController(
                        text: booking.productData[0]["location"]),
                    hintText: "Location",
                    readOnly: true,
                    suffix: const Icon(
                      Icons.location_pin,
                      color: kDarkGreyColor,
                    ),
                  ),
                  // SizedBox(height: getHeight(12)),
                  // Text(
                  //   "Attach Live Product Photos",
                  //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  // ),
                  // SizedBox(height: getHeight(10)),
                  // Obx(() {
                  //   return controller.uploadImages.isEmpty
                  //       ? Container()
                  //       : SizedBox(
                  //           height: getHeight(112),
                  //           child: ListView.builder(
                  //             padding: EdgeInsets.only(top: getHeight(20)),
                  //             scrollDirection: Axis.horizontal,
                  //             itemCount: controller.uploadImages.length,
                  //             itemBuilder: (context, index) {
                  //               return Padding(
                  //                   padding:
                  //                       EdgeInsets.only(right: getWidth(10)),
                  //                   child: Stack(
                  //                     children: [
                  //                       ClipRRect(
                  //                         borderRadius:
                  //                             BorderRadius.circular(5),
                  //                         child: Builder(
                  //                           builder: (context) {
                  //                             final String path = controller
                  //                                 .uploadImages[index];

                  //                             if (path.startsWith('http')) {
                  //                               return Image.network(
                  //                                 path,
                  //                                 fit: BoxFit.cover,
                  //                                 errorBuilder: (context, error,
                  //                                     stackTrace) {
                  //                                   return const Icon(
                  //                                       Icons.error,
                  //                                       color: Colors.red);
                  //                                 },
                  //                               );
                  //                             } else {
                  //                               return Image.file(
                  //                                 File(path),
                  //                                 fit: BoxFit.cover,
                  //                                 errorBuilder: (context, error,
                  //                                     stackTrace) {
                  //                                   return const Icon(
                  //                                       Icons.error,
                  //                                       color: Colors.red);
                  //                                 },
                  //                               );
                  //                             }
                  //                           },
                  //                         ),
                  //                       ),
                  //                       Positioned(
                  //                         top: getHeight(5),
                  //                         right: getWidth(5),
                  //                         child: InkWell(
                  //                           onTap: () {
                  //                             controller.removeImage(index);
                  //                           },
                  //                           child: CircleAvatar(
                  //                             radius: 10,
                  //                             child: Icon(
                  //                               Icons.close,
                  //                               size: 15.sp,
                  //                               color: kPurple1Color,
                  //                             ),
                  //                           ),
                  //                         ),
                  //                       )
                  //                     ],
                  //                   ));
                  //             },
                  //           ),
                  //         );
                  // }),
                  // SizedBox(height: getHeight(20)),
                  // InkWell(
                  //   onTap: () {
                  //     showImageSourceDialog(
                  //       context,
                  //       onTapCamera: () {
                  //         controller.pickCamera();
                  //         Get.back();
                  //       },
                  //       onTapGallery: () {
                  //         controller.changeImage();
                  //         Get.back();
                  //       },
                  //     );
                  //   },
                  //   child: Row(
                  //     children: [
                  //       Container(
                  //         height: getHeight(50),
                  //         width: getWidth(50),
                  //         decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(8),
                  //             border: Border.all(color: kGreyColor)),
                  //         child: Center(
                  //           child: Image.asset(
                  //             kUploadIcon,
                  //             height: getHeight(18),
                  //             width: getWidth(18),
                  //             color: kGreyColor,
                  //           ),
                  //         ),
                  //       ),
                  //       SizedBox(width: getWidth(16)),
                  //       Text('Upload Photo',
                  //           style: AppStyles.greyTextStyle().copyWith(
                  //             fontSize: 14.sp,
                  //           )),
                  //     ],
                  //   ),
                  // ),
                  // SizedBox(height: getHeight(14)),
                  // Row(
                  //   children: [
                  //     // Image.asset(kCheckCircleIcon,
                  //     //     height: getHeight(24), width: getWidth(24)),
                  //     GestureDetector(
                  //       onTap: () {
                  //         controller.isAgree.value = !controller.isAgree.value;
                  //       },
                  //       child: Obx(
                  //         () => Container(
                  //           width: getWidth(20),
                  //           height: getHeight(20),
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(12),
                  //             border: Border.all(
                  //                 width: getWidth(1.5), color: kPrimaryColor),
                  //             color: controller.isAgree.value
                  //                 ? kPrimaryColor
                  //                 : kPrimaryColor.withOpacity(0.2),
                  //           ),
                  //           child: Center(
                  //             child: Icon(
                  //               Icons.check,
                  //               color: controller.isAgree.value
                  //                   ? kWhiteColor
                  //                   : kPrimaryColor,
                  //               size: 15,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //     SizedBox(width: getWidth(10)),
                  //     RichText(
                  //       text: TextSpan(
                  //         text: 'I agree to the ',
                  //         style: AppStyles.blackTextStyle().copyWith(
                  //           fontSize: 14.sp,
                  //         ),
                  //         children: [
                  //           TextSpan(
                  //             text: 'renter’s terms and conditions',
                  //             style: AppStyles.blackTextStyle().copyWith(
                  //               fontSize: 14.sp,
                  //               decoration: TextDecoration.underline,
                  //               decorationColor: kPrimaryColor,
                  //               color: kPrimaryColor,
                  //             ),
                  //             recognizer: TapGestureRecognizer()
                  //               ..onTap = () {
                  //                 Get.toNamed(kTermsAndConditionsScreenRoute);
                  //               },
                  //           )
                  //         ],
                  //       ),
                  //     )
                  //   ],
                  // ),
                  SizedBox(height: getHeight(14)),
                  Row(
                    children: [
                      Text(
                        "Total Rental Price: ",
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 16.sp),
                      ),
                      Text(
                        "\$${booking.productData[0]["priceTotal"] * booking.dates.length}",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'ClashDisplay'),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(30)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(kChatDetailScreenRoute, arguments: {
                            'id': booking.customerId,
                            'name': booking.customerData.first['name'],
                            'imageUrl':
                                booking.customerData.first['profilePic'],
                          });
                        },
                        child: Container(
                          height: getHeight(50),
                          width: getWidth(50),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: kPrimaryColor,
                              )),
                          child: Center(
                            child: Image.asset(
                              kChat1Icon,
                              height: getHeight(22),
                              width: getWidth(22),
                            ),
                          ),
                        ),
                      ),
                      Obx(
                        () => controller.isLoading.value
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : CustomButton(
                                height: 50,
                                width: 287,
                                title: 'Sign Contract',
                                onTap: () async {
                                  // if (controller.uploadImages.isEmpty ||
                                  //     !controller.isAgree.value) {
                                  //   showCustomSnackbar("Error",
                                  //       "Please upload product images before pickup and agree to our platform terms and conditions!");
                                  // } else {
                                  //   Get.toNamed(kRentalContractScreenRoute2,
                                  //       arguments: {
                                  //         'booking': booking,
                                  //         'isRenter': true,
                                  //       });
                                  // }
                                  controller.confirmBooking(
                                    booking.id!, context, booking.rent);
                                }),
                      ),
                    ],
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
}
