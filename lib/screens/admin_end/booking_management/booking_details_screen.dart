import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class BookingDetailsScreen extends StatefulWidget {
  const BookingDetailsScreen({super.key});

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  final Booking booking = Get.arguments as Booking;
  int _currentIndex = 0;
  String formatDateRange(List<String> dates) {
    if (dates.isEmpty) return "No Dates Available";
    List<DateTime> parsedDates = dates.map((date) => DateTime.parse(date)).toList();
    parsedDates.sort();

    String startDate = DateFormat("MMM d").format(parsedDates.first);
    String endDate = DateFormat("MMM d, yyyy").format(parsedDates.last);

    return "$startDate - $endDate";
  }

  String formatAgreementDate(String date) {
    DateTime parsedDate = DateTime.parse(date);
    return DateFormat("MMM d, yyyy").format(parsedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Detail", textColor: kBlackColor, fontFamily: 'ClashDisplay'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(32)),
            CarouselSlider(
              options: CarouselOptions(
                height: getHeight(154),
                viewportFraction: 0.8,
                enableInfiniteScroll: booking.request.product.images!.length > 1,
                autoPlay: booking.request.product.images!.length > 1,
                onPageChanged: (index, reason) {
                  if(mounted) {
                    setState(() {
                    _currentIndex = index;
                  });
                  }
                },
              ),
              items: booking.request.product.images!.map((imageUrl) {
                return Builder(
                  builder: (BuildContext context) {
                    return SizedBox(
                      width: getWidth(260),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Center(
                            child: CircularProgressIndicator(),
                          ),
                          errorWidget: (context, url, error) => const Center(
                            child: Icon(Icons.image,size: 70, color: Colors.grey),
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
            SizedBox(height: getHeight(30)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    booking.request.product.name,
                    style: AppStyles.blackTextStyle()
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: getHeight(10)),
                  Row(
                    children: [
                      Text(
                        "\$${booking.request.product.priceTotal.toStringAsFixed(0)} ",
                        style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "(\$${booking.request.product.priceDeposit.toStringAsFixed(0)} Deposit Amount)",
                        style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(10)),
                  Text(
                    booking.request.product.description ?? 'No Description',
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                  ),
                  SizedBox(height: getHeight(24)),
                  Text(
                    "Agreement Date",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Set Date",
                    controller:
                        TextEditingController(text: formatAgreementDate(booking.agreementDate)),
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
                    controller: TextEditingController(text: booking.customer.name),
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
                        text: booking.renter.name),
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
                    controller:
                        TextEditingController(text: formatDateRange(booking.request.dates)),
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
                        text: booking.depositAmount.toStringAsFixed(0)),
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
                        text: booking.totalAmount.toStringAsFixed(0)),
                    readOnly: true,
                    suffixText: Text(
                      '\$\$\$',
                      style: AppStyles.darkGreyTextStyle(),
                    ),
                  ),
                  SizedBox(height: getHeight(48)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(kAllChatsScreenRoute);
                        },
                        child: Container(
                          height: getHeight(50),
                          width: getWidth(164),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: kPrimaryColor)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                kChatIcon,
                                height: getHeight(17),
                                width: getWidth(17),
                                color: kPrimaryColor,
                              ),
                              SizedBox(width: getWidth(10)),
                              Text(
                                'Renter',
                                textAlign: TextAlign.center,
                                style: AppStyles.interTextStyle().copyWith(
                                    fontSize: 16.sp, color: kPrimaryColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Get.toNamed(kAllChatsScreenRoute);
                        },
                        child: Container(
                          height: getHeight(50),
                          width: getWidth(164),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            gradient: const LinearGradient(
                                colors: [kPrimaryColor, kSecondaryColor],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                kChatIcon,
                                height: getHeight(17),
                                width: getWidth(17),
                              ),
                              SizedBox(width: getWidth(10)),
                              Text(
                                'Rentee',
                                textAlign: TextAlign.center,
                                style: AppStyles.interTextStyle().copyWith(
                                    fontSize: 16.sp, color: kWhiteColor),
                              ),
                            ],
                          ),
                        ),
                      )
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
