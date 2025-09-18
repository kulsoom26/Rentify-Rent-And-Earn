import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RequestReturnScreen extends StatefulWidget {
  const RequestReturnScreen({super.key});

  @override
  State<RequestReturnScreen> createState() => _RequestReturnScreenState();
}

class _RequestReturnScreenState extends State<RequestReturnScreen> {
  final BookingRenterModel booking = Get.arguments as BookingRenterModel;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat("MMM dd, yyyy");
    RenterBookingsController controller = Get.put(RenterBookingsController());
    String formattedDates = booking.dates
        .map((date) => formatter.format(DateTime.parse(date)))
        .join(", ");
    return Scaffold(
      appBar:
          customAppbar(title: "Return Confirmation", textColor: kBlackColor),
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
                    "Location",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                      height: 53,
                      controller: TextEditingController(
                          text: booking.customerData[0]["location"]),
                      hintText: "Location",
                      readOnly: true,
                      suffix: const Icon(
                        Icons.location_pin,
                        color: kDarkGreyColor,
                      )),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Product Before Pickup",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(10)),
                  SizedBox(
                    height: getHeight(112),
                    child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: booking.productImageBeforeByRenter.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(right: getWidth(20)),
                            child:
                                Image.network(booking.productImageBeforeByRenter[index]),
                          );
                        }),
                  ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Product After Pickup",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(10)),
                  SizedBox(
                    height: getHeight(112),
                    child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: booking.productImageAfterByRentee.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(right: getWidth(20)),
                            child:
                                Image.network(booking.productImageAfterByRentee[index]),
                          );
                        }),
                  ),
                  SizedBox(height: getHeight(64)),
                  Obx(
                    () => controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : CustomButton(
                            title: 'Accept Return',
                            onTap: () {
                              controller.updateBooking(
                                  booking.id!, "completed");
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
}
