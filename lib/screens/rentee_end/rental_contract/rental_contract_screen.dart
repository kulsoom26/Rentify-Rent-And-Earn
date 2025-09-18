import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/screens/rentee_end/single_product_detail/controller/product_detail_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class RentalContractScreen extends StatefulWidget {
  const RentalContractScreen({super.key});

  @override
  State<RentalContractScreen> createState() => _RentalContractScreenState();
}

class _RentalContractScreenState extends State<RentalContractScreen> {
  var arguments = Get.arguments as Map<String, dynamic>;
  late RequestRenteeModel booking;
  late bool isRenter;
  final ProductDetailController controller = Get.find();
  int _currentIndex = 0;
  String formatDates(List<DateTime> dates) {
    if (dates.isEmpty) return "Select Dates";
    return dates.map((date) => DateFormat('MMM dd').format(date)).join(", ");
  }

  double calculateTotalRentalFee() {
    int selectedDays = booking.rentalPeriod.length;
    if (selectedDays == 0) return 0.0;

    return selectedDays * booking.product.priceTotal;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    booking = arguments['booking'] as RequestRenteeModel;
    isRenter = arguments['isRenter'] as bool;
  }

  @override
  Widget build(BuildContext context) {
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
            booking.product.images.isEmpty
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
                      enableInfiniteScroll: booking.product.images.length > 1,
                      autoPlay: booking.product.images.length > 1,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: booking.product.images.map((imageUrl) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Hero(
                            tag: 'productImage_${booking.product.id}',
                            child: CachedNetworkImage(
                              imageUrl: imageUrl,
                              placeholder: (context, url) =>
                                  _buildImagePlaceholder(),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                              imageBuilder: (context, imageProvider) =>
                                  Container(
                                width: getWidth(260),
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage(imageUrl),
                                  ),
                                ),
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
                  booking.product.images.length,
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
                    controller:
                        TextEditingController(text: booking.agreementDate),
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
                    controller: TextEditingController(text: 'John Doe'),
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
                    controller: TextEditingController(
                        text: booking.product.creator.name),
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
                    controller: TextEditingController(
                        text: formatDates(booking.rentalPeriod)),
                    readOnly: true,
                    suffix: const Icon(
                      Icons.calendar_month,
                      color: kDarkGreyColor,
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Deposit Amount",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Deposit Amount",
                    controller: TextEditingController(
                        text: booking.product.priceDeposit.toStringAsFixed(0)),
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
                    controller: TextEditingController(
                        text: calculateTotalRentalFee().toStringAsFixed(2)),
                    readOnly: true,
                    suffixText: Text(
                      '\$\$\$',
                      style: AppStyles.darkGreyTextStyle(),
                    ),
                  ),
                  // SizedBox(height: getHeight(12)),
                  // Text(
                  //   booking.product.images.isNotEmpty
                  //       ? "Product Before Pickup"
                  //       : "",
                  //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  // ),
                  // SizedBox(height: getHeight(8)),
                  // GridView.builder(
                  //     shrinkWrap: true,
                  //     physics: const NeverScrollableScrollPhysics(),
                  //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //         crossAxisCount: 2,
                  //         mainAxisExtent: getHeight(112),
                  //         mainAxisSpacing: getHeight(20),
                  //         crossAxisSpacing: getWidth(20)),
                  //     itemCount: booking.product.images.length,
                  //     itemBuilder: (context, index) {
                  //       return Image.network(
                  //         booking.product.images[index],
                  //         errorBuilder: (context, error, stackTrace) {
                  //           return const Icon(Icons.error);
                  //         },
                  //       );
                  //     }),
                  SizedBox(height: getHeight(14)),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.isAgree.value = !controller.isAgree.value;
                        },
                        child: Obx(
                          () => Container(
                            width: getWidth(20),
                            height: getHeight(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  width: getWidth(1.5), color: kPrimaryColor),
                              color: controller.isAgree.value
                                  ? kPrimaryColor
                                  : kPrimaryColor.withOpacity(0.2),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.check,
                                color: controller.isAgree.value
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
                  CustomButton(
                      title: 'Submit',
                      onTap: () {
                        if (controller.signController.text.isEmpty) {
                          showCustomSnackbar(
                              'Error', 'Please provide your sign');
                        } else {
                          if (isRenter) {
                            Get.back();
                            Get.back();
                          } else {
                            Get.toNamed(kConfirmBookingScreenRoute,
                                arguments: booking);
                          }
                        }
                      }),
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
