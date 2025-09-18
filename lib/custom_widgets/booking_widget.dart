import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/utils/app_colors.dart';

class BookingWidget extends StatelessWidget {
  final Booking booking;

  const BookingWidget({super.key, required this.booking});

  String formatDateRange(List<String> dates) {
    if (dates.isEmpty) return "No Dates Available";
    List<DateTime> parsedDates =
        dates.map((date) => DateTime.parse(date)).toList();
    parsedDates.sort();

    String startDate = DateFormat("MMM d").format(parsedDates.first);
    String endDate = DateFormat("MMM d, yyyy").format(parsedDates.last);

    return "$startDate - $endDate";
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed(kBookingDetailScreenRoute, arguments: booking);
      },
      child: Container(
        width: getWidth(343),
        margin: EdgeInsets.only(bottom: getHeight(16)),
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(20), vertical: getHeight(22)),
        decoration: BoxDecoration(
          color: kWhiteColor,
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
              children: [
                SizedBox(
                  width: getWidth(91),
                  height: getHeight(84),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: (booking.request.product.images == null ||
                            booking.request.product.images!.isEmpty ||
                            booking.request.product.images!.first.isEmpty)
                        ? const Icon(Icons.image, size: 50, color: Colors.grey)
                        : CachedNetworkImage(
                            imageUrl: booking.request.product.images!.first,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) => const Center(
                              child: Icon(Icons.image,
                                  size: 70, color: Colors.grey),
                            ),
                          ),
                  ),
                ),
                SizedBox(width: getWidth(48)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.request.product.name,
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 16.sp),
                      ),
                      SizedBox(height: getHeight(4)),
                      Text(
                        "Rentee: ${booking.customer.name}",
                        style:
                            AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                      ),
                      SizedBox(height: getHeight(4)),
                      Text(
                        "Dates: ${formatDateRange(booking.request.dates)}",
                        style:
                            AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                      ),
                      SizedBox(height: getHeight(14)),
                      Text("Status: ${booking.status}",
                          style: AppStyles.greyTextStyle()
                              .copyWith(fontSize: 14.sp, color: kPrimaryColor)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(16)),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              InkWell(
                onTap: () {
                  Get.toNamed(kChatDetailScreenRoute, arguments: {
                    'id': booking.customer.userId,
                    'name': booking.customer.name,
                    'imageUrl': booking.customer.profilePic,
                  });
                },
                child: Container(
                  height: getHeight(31),
                  width: getWidth(131),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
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
                        style: AppStyles.interTextStyle()
                            .copyWith(fontSize: 14.sp, color: kWhiteColor),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(kChatDetailScreenRoute, arguments: {
                    'id': booking.renter.userId,
                    'name': booking.renter.name,
                    'imageUrl': booking.renter.profilePic,
                  });
                },
                child: Container(
                  height: getHeight(31),
                  width: getWidth(131),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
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
                        'Renter',
                        textAlign: TextAlign.center,
                        style: AppStyles.interTextStyle()
                            .copyWith(fontSize: 14.sp, color: kWhiteColor),
                      ),
                    ],
                  ),
                ),
              )
            ]),
          ],
        ),
      ),
    );
  }
}
