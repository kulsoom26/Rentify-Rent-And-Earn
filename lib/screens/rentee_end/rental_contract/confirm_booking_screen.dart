import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/screens/rentee_end/single_product_detail/controller/product_detail_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class ConfirmBookingScreen extends StatefulWidget {
  const ConfirmBookingScreen({super.key});

  @override
  State<ConfirmBookingScreen> createState() => _ConfirmBookingScreenState();
}

class _ConfirmBookingScreenState extends State<ConfirmBookingScreen> {
  final RequestRenteeModel booking = Get.arguments as RequestRenteeModel;
  int _currentIndex = 0;
  final ProductDetailController controller = Get.find();
  String formatDates(List<DateTime> dates) {
    if (dates.isEmpty) return "Select Dates";
    return dates.map((date) => DateFormat('MMM dd').format(date)).join(", ");
  }
  String approximateLoc = "";
   @override
  void initState() {
    super.initState();
    _getApproxLocation();
  }

  Future<void> _getApproxLocation() async {
    final approx = await controller.approximateAddressFromString(booking.product.location);
    setState(() {
      approximateLoc = approx;
    });
  }

  double calculateTotalRentalFee() {
    int selectedDays = booking.rentalPeriod.length;
    if (selectedDays == 0) return 0.0;

    return selectedDays * booking.product.priceTotal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Confirm Booking",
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
            SizedBox(height: getHeight(24)),
            Center(
              child: Text(
                booking.product.name,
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
                    "Location",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    height: 53,
                    controller: TextEditingController(
                      text: approximateLoc,
                    ),
                    hintText: "Location",
                    readOnly: true,
                    suffix: const Icon(
                      Icons.location_pin,
                      color: kDarkGreyColor,
                    ),
                  ),

                  SizedBox(height: getHeight(12)),
                  Text(
                    booking.product.images.isEmpty
                        ? ""
                        : "Attached Live Photos",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(10)),
                  SizedBox(
                    height: getHeight(112),
                    child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: booking.product.images.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(right: getWidth(20)),
                            child: Image.network(
                              booking.product.images[index],
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.error);
                              },
                            ),
                          );
                        }),
                  ),
                  SizedBox(height: getHeight(12)),
                  // Text(
                  //   "Attached Side Shots",
                  //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  // ),
                  // SizedBox(height: getHeight(10)),
                  // SizedBox(
                  //   height: getHeight(112),
                  //   child: ListView.builder(
                  //       shrinkWrap: true,
                  //       scrollDirection: Axis.horizontal,
                  //       itemCount: booking.product.images.length,
                  //       itemBuilder: (context, index) {
                  //         return Padding(
                  //           padding: EdgeInsets.only(right: getWidth(20)),
                  //           child: Image.network(
                  //             booking.product.images[index],
                  //             errorBuilder: (context, error, stackTrace) {
                  //               return const Icon(Icons.error);
                  //             },
                  //           ),
                  //         );
                  //       }),
                  // ),
                  //SizedBox(height: getHeight(10)),
                  Row(
                    children: [
                      Text(
                        "Total Price: ",
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 16.sp),
                      ),
                      Text(
                        "\$${calculateTotalRentalFee().toStringAsFixed(2)}",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'ClashDisplay'),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(67)),
                  Obx(() => controller.isLoadingRequest.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: kPrimaryColor,
                          ),
                        )
                      : CustomButton(
                          title: 'Confirm Booking',
                          onTap: () {
                            controller.addRequest();
                            // if (locationController.text.isEmpty) {
                            //   showCustomSnackbar('Error', 'Please add location');
                            // } else {
                            // showModalBottomSheet(
                            //   context: context,
                            //   isScrollControlled: true,
                            //   builder: (context) => PaymentBottomSheet(),
                            // );
                            //}
                          })),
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
