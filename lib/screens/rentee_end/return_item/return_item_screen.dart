import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/rentee_end/return_item/controller/return_item_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class ReturnItemScreen extends StatefulWidget {
  const ReturnItemScreen({super.key});

  @override
  State<ReturnItemScreen> createState() => _ReturnItemScreenState();
}

class _ReturnItemScreenState extends State<ReturnItemScreen> {
  final Booking booking = Get.arguments as Booking;
  final ReturnItemController controller = Get.find();
  int _currentIndex = 0;
  late String formattedDates;

  @override
  void initState() {
    super.initState();
    formattedDates = _getFormattedDateRange(booking.request.dates);
  }

 String _getFormattedDateRange(List<String> dates) {
  if (dates.isEmpty) return "No Dates Available";

  List<DateTime> parsedDates = dates.map((date) {
    return DateTime.parse(date);
  }).toList();
  
  parsedDates.sort(); 

  String firstDate = DateFormat("MMM dd").format(parsedDates.first);
  String lastDate = DateFormat("MMM dd").format(parsedDates.last);

  return "$firstDate - $lastDate";
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Return Item",
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(26)),
            booking.request.product.images!.isEmpty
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
                          booking.request.product.images!.length > 1,
                      autoPlay: booking.request.product.images!.length > 1,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: booking.request.product.images!.map((imageUrl) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Hero(
                            tag: 'productImage_${booking.request.product.id}',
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
                  booking.request.product.images!.length,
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
                booking.request.product.name,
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
                    "Location",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    height: 53,
                    controller: TextEditingController(text: booking.request.product.location),
                    hintText: "Location",
                    readOnly: true,
                    suffix: const Icon(
                      Icons.location_pin,
                      color: kDarkGreyColor,
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Attached Live Photos (After Images)",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(10)),
                  InkWell(
                    onTap: controller.changeLiveImage,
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
                  SizedBox(height: getHeight(15)),
                  Obx(() {
                    return controller.liveImages.isEmpty
                        ? Container()
                        : SizedBox(
                            height: getHeight(100),
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.liveImages.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.only(right: getWidth(10)),
                                  child: Image.file(
                                    File(controller.liveImages[index]),
                                    height: getHeight(80),
                                    width: getWidth(80),
                                    fit: BoxFit.cover,
                                  ),
                                );
                              },
                            ),
                          );
                  }),
                  SizedBox(height: getHeight(24)),
                  Obx(() => controller.isLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: kPrimaryColor,
                          ),
                        )
                      : CustomButton(
                          title: 'Return Item',
                          onTap: () {
                            controller.returnItem(id: booking.id);
                          })),
                  SizedBox(height: getHeight(20)),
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
