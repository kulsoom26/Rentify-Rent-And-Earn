import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/rentee_end/booking/controller/booking_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class ExtendBookingScreen extends StatefulWidget {
  const ExtendBookingScreen({super.key});

  @override
  State<ExtendBookingScreen> createState() => _ExtendBookingScreenState();
}

class _ExtendBookingScreenState extends State<ExtendBookingScreen> {
  final Booking booking = Get.arguments as Booking;
  final BookingController controller = Get.find();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Extend Booking",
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
                    "Extend Booking Dates",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  Obx(() => CustomTextField(
                        hintText: "Select Dates",
                        focusBorderColor: kGreyShade2Color,
                        focusColor: kGreyShade1Color,
                        controller: TextEditingController(
                            text: controller.selectedDateRange.value == null
                                ? "Select Dates"
                                : "${DateFormat('MMM dd').format(controller.selectedDateRange.value!.start)} - ${DateFormat('MMM dd').format(controller.selectedDateRange.value!.end)}"),
                        readOnly: true,
                        suffix: const Icon(
                          Icons.calendar_month,
                          color: kDarkGreyColor,
                        ),
                        onTap: () async {
                          DateTime now = DateTime.now();
                          DateTime lastDate = now
                              .add(const Duration(days: 365)); // One year limit

                          DateTimeRange? pickedDateRange =
                              await showDateRangePicker(
                            context: context,
                            firstDate: now,
                            lastDate: lastDate,
                            initialDateRange:
                                controller.selectedDateRange.value,
                            builder: (context, child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                  primaryColor: kPrimaryColor,
                                  colorScheme: const ColorScheme.light(
                                      primary: kPrimaryColor),
                                  buttonTheme: const ButtonThemeData(
                                      textTheme: ButtonTextTheme.primary),
                                ),
                                child: child!,
                              );
                            },
                          );

                          if (pickedDateRange != null) {
                            controller.selectedDateRange.value =
                                pickedDateRange;

                            // Automatically select all dates in the range
                            controller.selectedDates.value = List.generate(
                              pickedDateRange.end
                                      .difference(pickedDateRange.start)
                                      .inDays +
                                  1,
                              (index) => pickedDateRange.start
                                  .add(Duration(days: index)),
                            );
                          }
                        },
                      )),
                  SizedBox(height: getHeight(300)),
                  CustomButton(
                    title: 'Send Request',
                    onTap: () {
                      final productName = booking.request.product.name;
                      final lastDateString = booking.request.dates.isNotEmpty
                          ? DateFormat("dd-MM-yyyy").format(
                              DateFormat("yyyy-MM-dd")
                                  .parse(booking.request.dates.last),
                            )
                          : 'N/A';

                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            backgroundColor: kWhiteColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            title: Text(
                              'Extend Your Booking',
                              textAlign: TextAlign.center,
                              style: AppStyles.blackTextStyle()
                                  .copyWith(fontSize: 20.sp),
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    style: AppStyles.greyTextStyle().copyWith(
                                        color: kBlackShadeColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w500),
                                    children: [
                                      const TextSpan(
                                          text: "Your current booking for "),
                                      TextSpan(
                                        text: productName,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const TextSpan(
                                          text: " is scheduled to end on "),
                                      TextSpan(
                                        text: lastDateString,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const TextSpan(
                                          text:
                                              ". Would you like to extend your booking?"),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Note that extending your booking may include additional '
                                  'charges, which will be subject to the renter\'s approval.',
                                  style: AppStyles.greyTextStyle().copyWith(
                                      color: kBlackShadeColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            actions: [
                              Obx(
                                () => controller.isLoading1.value
                                    ? const Center(
                                        child: CircularProgressIndicator(
                                            color: kPrimaryColor),
                                      )
                                    : CustomButton(
                                        title: 'Extend',
                                        onTap: () async {
                                          final success =
                                              await controller.extendBooking(
                                                  bookingId: booking.id);

                                          if (success) {
                                            showDialog(
                                              barrierDismissible: true,
                                              context: context,
                                              builder: (context) {
                                                return AlertDialog(
                                                  backgroundColor: kWhiteColor,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  title: Text(
                                                    'Request Submitted',
                                                    textAlign: TextAlign.center,
                                                    style: AppStyles
                                                            .blackTextStyle()
                                                        .copyWith(
                                                            fontSize: 20.sp),
                                                  ),
                                                  content: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        'Your extension request has been submitted. '
                                                        'We will notify you once the renter reviews and approves '
                                                        'or rejects your request.',
                                                        style: AppStyles
                                                                .greyTextStyle()
                                                            .copyWith(
                                                          color:
                                                              kBlackShadeColor,
                                                          fontSize: 15.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  actions: [
                                                    CustomButton(
                                                      title: 'Home',
                                                      onTap: () {
                                                        Get.close(3);
                                                      },
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          }
                                        }),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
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
