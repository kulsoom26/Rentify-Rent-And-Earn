import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/image_full_view.dart';
import 'package:rental_app/custom_widgets/product_tile.dart';
import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';
import 'package:rental_app/screens/rentee_end/single_product_detail/controller/product_detail_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';

class SingleProductDetailScreen extends StatefulWidget {
  const SingleProductDetailScreen({super.key});

  @override
  State<SingleProductDetailScreen> createState() =>
      _SingleProductDetailScreenState();
}

class _SingleProductDetailScreenState extends State<SingleProductDetailScreen> {
  final ProductDetailController controller = Get.put(ProductDetailController());
  final RenteeHomeController homeController = Get.put(RenteeHomeController());
  int _currentIndex = 0;

  String formatDates(List<DateTime> dates) {
    if (dates.isEmpty) return "Select Dates";
    return dates.map((date) => DateFormat('MMM dd').format(date)).join(", ");
  }

  @override
void initState() {
  super.initState();
  _initialize();
}

Future<void> _initialize() async {
  controller.productId.value = Get.arguments;
  await controller.getToken(); 

  if (controller.isLoggedIn.value) {
    await controller.getProductDetail();
    await controller.getUserData();
  } else {
    await controller.getProductDetailGeneral();
  }
}


  Future<void> openGoogleMaps(String query) async {
    final encodedQuery = Uri.encodeComponent(query);
    final url = 'https://www.google.com/maps/search/?api=1&query=$encodedQuery';
    if (await launch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Detail",
          actions: [
            Obx(() {
              if(controller.isLoggedIn.value){
                return InkWell(
              onTap: (){
                showReportDialog(context,controller.product.value.id);
              },
              child: Container(
                width: getWidth(28),
                height: getHeight(28),
                margin: EdgeInsets.only(right: getWidth(10)),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: kPrimaryColor,width: getWidth(1),
                  ),borderRadius: BorderRadius.circular(20),

                ),
                child:  Center(
                  child: Image.asset(kReportIcon, width: getWidth(15),),
                ),
              ),
            );
              }
              else{
                return const SizedBox.shrink();
              }
            }),
            
          ],
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }
          
          ),
      body: Obx(() => controller.isLoading.value
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    height: getHeight(250),
                    width: double.infinity,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: getHeight(10)),
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    height: 20,
                    width: 200,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: getHeight(10)),
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    height: 15,
                    width: 150,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: getHeight(10)),
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    height: 50,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: getHeight(20)),
                SizedBox(
                  height: 210,
                  child: ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
                      itemCount: 3,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            margin: const EdgeInsets.only(right: 15),
                            width: 150,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        );
                      }),
                )
              ],
            )
          : controller.isError.value
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        controller.errorMessage.value,
                        style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp, fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: getHeight(10)),
                      IconButton(
                        onPressed: controller.getProductDetail,
                        icon: const Icon(Icons.replay_outlined),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: getHeight(32)),
                      controller.product.value.images.isEmpty
                          ? Container(
                              height: getHeight(154),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                              ),
                              child: const Icon(Icons.image,
                                  size: 50, color: Colors.grey),
                            )
                          : CarouselSlider(
  options: CarouselOptions(
    height: getHeight(154),
    viewportFraction: 0.8,
    enableInfiniteScroll: controller.product.value.images.length > 1,
    autoPlay: controller.product.value.images.length > 1,
    onPageChanged: (index, reason) {
      setState(() {
        _currentIndex = index;
      });
    },
  ),
  items: controller.product.value.images.map((imageUrl) {
    return Builder(
      builder: (BuildContext context) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FullScreenImageView(
                  imageUrl: imageUrl,
                  heroTag: 'productImage_${controller.product.value.id}',
                ),
              ),
            );
          },
          child: Hero(
            tag: 'productImage_${controller.product.value.id}',
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              placeholder: (context, url) => _buildImagePlaceholder(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
              imageBuilder: (context, imageProvider) => Container(
                width: getWidth(260),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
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
                            controller.product.value.images.length,
                            (index) => Container(
                              margin:
                                  EdgeInsets.symmetric(horizontal: getWidth(4)),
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
                              controller.product.value.name,
                              style: AppStyles.blackTextStyle().copyWith(
                                  fontSize: 18.sp, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: getHeight(10)),
                            Row(
                              children: [
                                Text(
                                  "\$${controller.product.value.priceTotal.toStringAsFixed(0)} ",
                                  style: AppStyles.blackTextStyle().copyWith(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  "(\$${controller.product.value.priceDeposit.toStringAsFixed(0)} Deposit Amount)",
                                  style: AppStyles.blackTextStyle().copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: getHeight(10)),
                            Text(
                              controller.product.value.description,
                              style: AppStyles.greyTextStyle()
                                  .copyWith(fontSize: 14.sp),
                            ),
                            SizedBox(height: getHeight(10)),
                            // InkWell(
                            //   onTap: () async {
                            //     Get.to(() => DirectionsScreen(address: controller.product.value.location));

                            //   },
                            //   child: Text(
                            //     controller.product.value.location,
                            //     style: AppStyles.greyTextStyle().copyWith(
                            //         fontSize: 14.sp, color: kBlackColor),
                            //   ),
                            // ),
                            MeetupPreferenceWidget(
                              address: controller.product.value.location,
                            ),

                            SizedBox(height: getHeight(24)),
                            renterDetails(controller.product.value.creator),
                            SizedBox(height: getHeight(16)),
                            Text(
                              "More from Renter",
                              style: AppStyles.blackTextStyle().copyWith(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'ClashDisplay'),
                            ),
                            SizedBox(height: getHeight(16)),
                            SizedBox(
                              height: getHeight(215),
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: controller.topProducts.length,
                                itemBuilder: (context, index) {
                                  final item = controller.topProducts[index];

                                  return InkWell(
                                    onTap: () {
                                      controller.productId.value = item.id;
                                      controller.getProductDetail();
                                      controller.getUserData();
                                    },
                                    child: Padding(
                                      padding:
                                          EdgeInsets.only(right: getWidth(15)),
                                      child: ProductTile(product: item),
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: getHeight(23)),
                            if(controller.isLoggedIn.value)...[
Text(
                              "Check Availability",
                              style: AppStyles.blackTextStyle()
                                  .copyWith(fontSize: 16.sp),
                            ),
                            SizedBox(height: getHeight(8)),
                            Obx(() => CustomTextField(
                                  hintText: "Select Dates",
                                  focusBorderColor: kGreyShade2Color,
                                  focusColor: kGreyShade1Color,
                                  controller: TextEditingController(
                                      text: controller
                                                  .selectedDateRange.value ==
                                              null
                                          ? "Select Dates"
                                          : "${DateFormat('MMM dd').format(controller.selectedDateRange.value!.start)} - ${DateFormat('MMM dd').format(controller.selectedDateRange.value!.end)}"),
                                  readOnly: true,
                                  suffix: const Icon(
                                    Icons.calendar_month,
                                    color: kDarkGreyColor,
                                  ),
                                  onTap: () async {
                                    DateTime now = DateTime.now();
                                    DateTime lastDate = now.add(const Duration(
                                        days: 365)); // One year limit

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
                                            colorScheme:
                                                const ColorScheme.light(
                                                    primary: kPrimaryColor),
                                            buttonTheme: const ButtonThemeData(
                                                textTheme:
                                                    ButtonTextTheme.primary),
                                          ),
                                          child: child!,
                                        );
                                      },
                                    );

                                    if (pickedDateRange != null) {
                                      controller.selectedDateRange.value =
                                          pickedDateRange;

                                      // Automatically select all dates in the range
                                      controller.selectedDates.value =
                                          List.generate(
                                        pickedDateRange.end
                                                .difference(
                                                    pickedDateRange.start)
                                                .inDays +
                                            1,
                                        (index) => pickedDateRange.start
                                            .add(Duration(days: index)),
                                      );
                                    }
                                  },
                                )),
                            SizedBox(height: getHeight(34)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Get.toNamed(kChatDetailScreenRoute,
                                        arguments: {
                                          'id': controller
                                              .product.value.creator.userId,
                                          'name': controller
                                              .product.value.creator.name,
                                          'imageUrl': controller
                                              .product.value.creator.profilePic,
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
                                Obx(() => CustomButton(
                                    height: 50,
                                    width: 287,
                                    title: controller.buttonText.value,
                                    onTap: () async {
                                      if (controller.selectedDates.isEmpty) {
                                        showCustomSnackbar(
                                            "Error", "Please select dates.");
                                      } else {
                                        if (controller.buttonText.value ==
                                            "Sign Contract") {
                                              print(controller.user.value != null ? controller.user.value!.name : "No user");
                                          final RequestRenteeModel request =
                                              RequestRenteeModel(
                                                  product:
                                                      controller.product.value,
                                                  agreementDate: DateFormat(
                                                          'MMM d, y')
                                                      .format(DateTime.now()),
                                                  renteeName: controller
                                                      .user.value!.name,
                                                  rentalPeriod:
                                                      controller.selectedDates,
                                                  bookingStatus: 'pending');
                                          Get.toNamed(
                                              kRentalContractScreenRoute,
                                              arguments: {
                                                'booking': request,
                                                'isRenter': false,
                                              });
                                        } else {
                                          controller.buttonText.value =
                                              "Checking...";
                                          showWaitingDialog(context);
                                          await Future.delayed(
                                              const Duration(seconds: 4));

                                          bool isAvailable = controller
                                              .selectedDates
                                              .every((date) => !controller
                                                  .unavailableDates
                                                  .any((unavailable) =>
                                                      isSameDay(
                                                          date, unavailable)));

                                          if (isAvailable) {
                                            Get.back();
                                            controller.buttonText.value =
                                                "Sign Contract";
                                          } else {
                                            controller.buttonText.value =
                                                "Check Availability";
                                            Get.back();
                                            showNotAvailableDialog(
                                                context,
                                                controller
                                                    .product.value.bookedDates);
                                          }
                                        }
                                      }
                                    })),
                              ],
                            ),
                            ],
                            if(!controller.isLoggedIn.value)

                            CustomButton(
                                    height: 50,
                                    width: Get.width,
                                    title: "Login",
                                    onTap: () async {
                                      Get.toNamed(kOnBoardingScreenRoute);
                                      
                                    }),
                                    SizedBox(height: getHeight(34)),
                          ],
                        ),
                      ),
                    ],
                  ),
                )),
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

  Widget renterDetails(UserModel renter) {
    return InkWell(
      onTap: () {
        if(controller.isLoggedIn.value){
Get.toNamed(kRenterDetailScreenRoute, arguments: renter.userId);
        }
        
        // print(renter.profilePic);
      },
      child: Row(
        children: [
          CircleAvatar(
            radius: getWidth(24),
            backgroundImage: renter.profilePic != ""
                ? NetworkImage(renter.profilePic)
                : AssetImage(kDummy),
          ),
          SizedBox(width: getWidth(12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    renter.name,
                    style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'ClashDisplay'),
                  ),
                  SizedBox(width: getWidth(14)),
                  // Row(
                  //   children: [
                  //     Icon(Icons.star, color: kOrangeColor, size: 15.sp),
                  //     SizedBox(width: getWidth(4)),
                  //     Text(
                  //       "${renter.rating.toStringAsFixed(1)} ",
                  //       style: AppStyles.blackTextStyle().copyWith(
                  //           fontSize: 13.sp, fontFamily: 'SFProDisplay'),
                  //     ),
                  //     Text(
                  //       "(${renter.comments.length})",
                  //       style: AppStyles.greyTextStyle().copyWith(
                  //           fontSize: 13.sp, fontFamily: 'SFProDisplay'),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
              SizedBox(height: getHeight(2)),
              Text(
                renter.phoneNumber,
                style: AppStyles.greyTextStyle().copyWith(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'SFProDisplay'),
              ),
            ],
          ),
          const Spacer(),
          if(controller.isLoggedIn.value)
          CustomButton(
            height: 36,
            width: 59,
            colors: const [kGreyShade8Color, kGreyShade8Color],
            textColor: kBlackShadeColor,
            textSize: 14,
            title: "View",
            onTap: () {
              Get.toNamed(kRenterDetailScreenRoute, arguments: renter.userId);
            },
          )
        ],
      ),
    );
  }

  Future<void> showNotAvailableDialog(
    BuildContext context,
    List<String> bookedDates,
  ) async {
    List<String> formattedDates = bookedDates.map((date) {
      DateTime parsedDate = DateTime.parse(date);
      return DateFormat('dd/MM/yyyy').format(parsedDate);
    }).toList();

    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          width: getWidth(350),
          height: getHeight(360),
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(31),
            vertical: getHeight(20),
          ),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'The item is currently not\navailable.',
                textAlign: TextAlign.center,
                style: AppStyles.greyTextStyle().copyWith(
                  fontSize: 20.sp,
                  color: kPrimaryColor,
                  fontFamily: 'SFProDisplay',
                ),
              ),
              SizedBox(height: getHeight(10)),
              Text(
                'Following dates are booked.',
                textAlign: TextAlign.center,
                style: AppStyles.greyTextStyle().copyWith(
                  fontSize: 16.sp,
                  color: kPrimaryColor,
                  fontFamily: 'SFProDisplay',
                ),
              ),
              SizedBox(height: getHeight(10)),
              SizedBox(
                height: getHeight(200),
                child: SingleChildScrollView(
                  child: Column(
                    children: formattedDates.map((date) {
                      return Text(
                        date,
                        textAlign: TextAlign.center,
                        style: AppStyles.greyTextStyle().copyWith(
                          fontSize: 14.sp,
                          color: kBlackShade1Color,
                          fontFamily: 'SFProDisplay',
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              // SizedBox(height: getHeight(20)),
              // CustomButton(
              //   title: 'Notify me, When Available',
              //   onTap: () {},
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> showWaitingDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        shadowColor: kWhiteColor,
        backgroundColor: kWhiteColor,
        surfaceTintColor: kWhiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        ),
        child: Container(
          width: getWidth(375),
          height: getHeight(196),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/waiting.gif',
                height: getHeight(175),
                width: getWidth(175),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Future<void> showReportDialog(BuildContext context, String productId) async {
  RxString selectedReason = ''.obs;
  TextEditingController reasonController = TextEditingController();

  showDialog(
    context: context,
    builder: (_) => Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Report",
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w500
              )
            ),
            SizedBox(height: getHeight(12)),
            Text(
              "Your report is anonymous, let us know the details of your report!",
              style: AppStyles.greyTextStyle()
            ),
            SizedBox(height: getHeight(15)),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _reportButton("Misleading Information", selectedReason),
                _reportButton("Fraudulent", selectedReason),
                _reportButton("Inappropriate Content", selectedReason),
              ],
            ),
            SizedBox(height: getHeight(15)),

            Text(
              "Reason",
               style: AppStyles.blackTextStyle().copyWith(
                fontSize: 16.sp,
              )
            ),
            SizedBox(height: getHeight(10)),
            TextField(
              controller: reasonController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Reason here...",
                filled: true,
                fillColor: kGreyShade1Color,
                hintStyle: TextStyle(color: Colors.grey.shade400),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: kGreyShade2Color
                  )
                ),
              ),
            ),
            SizedBox(height: getHeight(20)),
            CustomButton(
              height: 50,
              width: double.infinity,
              title: "Submit Report",
              onTap: () async {
                if (selectedReason.value.isNotEmpty || reasonController.text.isNotEmpty) {
                  Get.back(); 
                  await controller.submitReport(
                    productId: productId,
                    reason: selectedReason.value,
                    detail: reasonController.text,
                  );
                } else {
                  showCustomSnackbar("Error", "Please select a reason or provide details.");
                }
              },
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _reportButton(String title, RxString selectedReason) {
  return GestureDetector(
    onTap: () {
      selectedReason.value = title;
    },
    child: Obx(
      () => Container(
        padding: EdgeInsets.symmetric(horizontal: getWidth(12), vertical: getHeight(8)),
        decoration: BoxDecoration(
          color: selectedReason.value == title
              ? kPrimaryColor
              : kGreyShade11Color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selectedReason.value == title ? kWhiteColor : kBlackColor,
            fontWeight:selectedReason.value == title? FontWeight.bold: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}
}



class MeetupPreferenceWidget extends StatefulWidget {
  final String address;

  const MeetupPreferenceWidget({super.key, required this.address});

  @override
  _MeetupPreferenceWidgetState createState() => _MeetupPreferenceWidgetState();
}

class _MeetupPreferenceWidgetState extends State<MeetupPreferenceWidget> {
  LatLng? location;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _getApproximateLatLngFromAddress();
  }

  Future<void> _getApproximateLatLngFromAddress() async {
    try {
      List<Location> locations = await locationFromAddress(widget.address);
      if (locations.isNotEmpty) {
        double lat = locations.first.latitude;
        double lng = locations.first.longitude;

        LatLng approximateLocation = _getApproximateLocation(lat, lng);

        setState(() {
          location = approximateLocation;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "Could not get location";
        isLoading = false;
      });
    }
  }

  LatLng _getApproximateLocation(double lat, double lng) {
    final Random random = Random();

    double latOffset = (random.nextDouble() * 0.003) - 0.0015;
    double lngOffset = (random.nextDouble() * 0.003) - 0.0015;

    return LatLng(lat + latOffset, lng + lngOffset);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: location != null
          ? () => Get.toNamed(kDirectionsScreenRoute, arguments: widget.address)

          : null,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Meetup preferences",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: getHeight(8)),

            isLoading
                ? const Center(child: CircularProgressIndicator())
                : errorMessage != null
                    ? Text(errorMessage!, style: const TextStyle(color: Colors.red))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 80,
                          width: double.infinity,
                          child: Stack(
                            children: [
                              GoogleMap(
                                initialCameraPosition: CameraPosition(
                                  target: location!,
                                  zoom: 12,
                                ),
                                markers: {
                                  Marker(
                                    markerId: const MarkerId("approximate_location"),
                                    position: location!,
                                    icon: BitmapDescriptor.defaultMarkerWithHue(
                                        BitmapDescriptor.hueBlue),
                                  ),
                                },
                                zoomControlsEnabled: false,
                                scrollGesturesEnabled: false,
                                rotateGesturesEnabled: false,
                                tiltGesturesEnabled: false,
                              ),
                            ],
                          ),
                        ),
                      ),
            SizedBox(height: getHeight(8)),

            Text(
              widget.address,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),

            Text(
              "Approximate location",
              style: TextStyle(fontSize: 13.sp, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}