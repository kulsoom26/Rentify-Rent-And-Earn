import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/product_tile_renter.dart';
import 'package:rental_app/screens/renter_end/renter_bottom_bar/controller/renter_bottom_bar_controller.dart';
import 'package:rental_app/screens/renter_end/renter_home/controller/renter_home_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class RenterHomeScreen extends StatelessWidget {
  final RenterHomeController controller = Get.find();

  RenterHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        height: getHeight(92),
            width: getWidth(89),
        child: FloatingActionButton(
          onPressed: () {
            
            Get.offAllNamed(kRenteeBottomBarScreenRoute);
          },
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          focusElevation: 0.0,
          hoverElevation: 0.0,
          highlightElevation: 0.0,
          splashColor: Colors.transparent,
          child: Image.asset(
            kSwitchRenteeIcon,
            height: getHeight(112),
            width: getWidth(129),
          ),
        ),
      ),
      appBar: AppBar(
        toolbarHeight: getHeight(50),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rentify',
              style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                  fontFamily: 'ClashDisplay'),
            ),
            Text(
              '5,000+ products and categories.',
              style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'SFProDisplay'),
            ),
          ],
        ),
        backgroundColor: kBgColor,
        surfaceTintColor: kBgColor,
        elevation: 0,
        actions: [
          InkWell(
            onTap: () {
              Get.toNamed(kRenteeNotificationsScreenRoute);
              // controller.getRequests();
            },
            child: Container(
              height: getHeight(44),
              width: getWidth(44),
              margin: EdgeInsets.only(right: getWidth(10)),
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: kGreyShade11Color),
              child: Center(
                child: Image.asset(
                  kNotificationIcon,
                  height: getHeight(28),
                  width: getWidth(28),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Get.toNamed(kRenterProfileScreenRoute);
            },
            child: Obx(
              () => CircleAvatar(
                backgroundImage: controller.imageUrl.value == ''
                    ? AssetImage(kDummy)
                    : NetworkImage(controller.imageUrl.value),
                radius: 18,
              ),
            ),
          ),
          SizedBox(width: getWidth(16)),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(25)),
                CustomTextField(
                  controller: controller.searchController,
                  fillColor: kGreyShade13Color,
                  borderColor: kGreyShade13Color,
                  focusBorderColor: kGreyShade13Color,
                  focusColor: kGreyShade13Color,
                  hintColor: kGreyShade7Color,
                  hintText: "Search products",
                  prefix: Icon(
                    Icons.search,
                    color: kGreyShade7Color.withOpacity(0.7),
                  ),
                  onChanged: (value) {
                    controller.searchProducts(value);
                  },
                ),
                SizedBox(height: getHeight(26)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => statsContainer(
                          iconPath: kUnionIcon,
                          title: controller.totalProduct.value.toString(),
                          subtitle: 'Products',
                          onTap: () {
                            final RenterBottomBarController controller =
                                Get.find();
                            controller.changeIndex(1);
                          }),
                    ),
                    Obx(
                      () => statsContainer(
                          iconPath: kGraphIcon,
                          title: controller.totalRentOut.value.toString(),
                          subtitle: 'Rented Out',
                          onTap: () {
                            final RenterBottomBarController controller =
                                Get.find();
                            controller.changeIndex(2);
                          }),
                    ),
                    Obx(
                      () => statsContainer(
                          iconPath: kUnion1Icon,
                          title: '\$${controller.walletBalance.value}',
                          subtitle: 'Wallet Balance',
                          onTap: () {
                            final RenterBottomBarController controller =
                                Get.find();
                            controller.changeIndex(3);
                          }),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(21)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upcoming Requests',
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'ClashDisplay'),
                    ),
                    InkWell(
                      onTap: () {
                        final RenterBottomBarController controller = Get.find();
                        controller.changeIndex(2);
                      },
                      child: Text(
                        'View All',
                        style: AppStyles.greyTextStyle().copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'SFProDisplay'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(16)),
                Obx(() {
                  if(controller.isLoading1.value){
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (controller.upcomingRequests.isEmpty) {
                    return Center(
                      child: Text(
                        "No requests available",
                        style:
                            AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
                      ),
                    );
                  }

                  return Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: controller.upcomingRequests.length,
                      itemBuilder: (context, index) {
                        final booking = controller.upcomingRequests[index];
                        final totalPrice = booking.productData[0]
                                ['priceTotal'] *
                            booking.dates.length;
                        return Column(
                          children: [
                            InkWell(
                              onTap: () {
                                Get.toNamed(kRenteeDetailScreenRoute,
                                    arguments: booking);
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      booking.customerData[0]
                                                  ["profilePicture"] ==
                                              ''
                                          ? Image.asset(kShopIcon,
                                              height: getHeight(24),
                                              width: getWidth(24),
                                              color: kBlackShadeColor)
                                          : ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.network(
                                                booking.customerData[0]
                                                    ["profilePicture"],
                                                height: getHeight(24),
                                                width: getWidth(24),
                                              ),
                                            ),
                                      SizedBox(width: getWidth(9)),
                                      Text(
                                          booking.customerData[0]["name"] ?? '',
                                          style: AppStyles.blackTextStyle()
                                              .copyWith(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                  fontFamily: 'ClashDisplay')),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(Icons.star,
                                          size: 16.sp, color: kOrangeColor),
                                      SizedBox(width: getWidth(5)),
                                      Text(
                                          booking.customerData[0]
                                                  ["averageRating"]
                                              .toString(),
                                          style: AppStyles.blackTextStyle()
                                              .copyWith(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: 'SFProDisplay')),
                                      SizedBox(width: getWidth(3)),
                                      Text(
                                          '(${booking.customerData[0]["totalReviews"]})',
                                          style: AppStyles.greyTextStyle()
                                              .copyWith(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: 'SFProDisplay')),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: getHeight(10)),
                            Container(
                              width: getWidth(343),
                              height: getHeight(184),
                              margin: EdgeInsets.only(bottom: getHeight(16)),
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(20),
                                  vertical: getHeight(12)),
                              decoration: BoxDecoration(
                                color: Colors.white,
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(5),
                                        child: Image.network(
                                          booking.productData[0]["images"][0],
                                          height: getHeight(90),
                                          width: getWidth(90),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            right: getWidth(35),
                                            left: getWidth(10)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(booking.productData[0]["name"],
                                                style: AppStyles
                                                        .blackTextStyle()
                                                    .copyWith(
                                                        fontSize: 16.sp,
                                                        fontFamily:
                                                            'SFProDisplay')),
                                            SizedBox(height: getHeight(4)),
                                            SizedBox(
                                              width: getWidth(160),
                                              child: Text(
                                                booking.productData[0]
                                                    ["location"],
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                style: AppStyles.greyTextStyle()
                                                    .copyWith(
                                                  fontSize: 14.sp,
                                                  fontFamily: 'SFProDisplay',
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: getHeight(15)),
                                            Text('\$$totalPrice',
                                                style: AppStyles
                                                        .blackTextStyle()
                                                    .copyWith(
                                                        fontSize: 18.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontFamily:
                                                            'ClashDisplay')),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: getHeight(15)),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Obx(
                                        () => controller.isDeclining.value
                                            ? const CircularProgressIndicator()
                                            : CustomButton(
                                                height: 50,
                                                width: 145,
                                                colors: const [
                                                  kGreyShade8Color,
                                                  kGreyShade8Color
                                                ],
                                                textSize: 16,
                                                title: 'Decline',
                                                textColor: kPrimaryColor,
                                                onTap: () {
                                                  controller.declineRequest(
                                                      booking.id!);
                                                }),
                                      ),
                                      CustomButton(
                                          height: 50,
                                          width: 145,
                                          textSize: 16,
                                          title: 'Accept',
                                          onTap: () {
                                            Get.toNamed(
                                                kRenterConfirmBookingScreenRoute,
                                                arguments: booking);
                                          }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                }),
                SizedBox(height: getHeight(20)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'My Products',
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'ClashDisplay'),
                    ),
                    InkWell(
                      onTap: () {
                        final RenterBottomBarController controller = Get.find();
                        controller.changeIndex(1);
                      },
                      child: Text(
                        'View All',
                        style: AppStyles.greyTextStyle().copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'SFProDisplay'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(16)),
                Obx(() {
                  if (controller.isLoading.value) {
                    return Expanded(
                      child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: getHeight(16),
                            crossAxisSpacing: getWidth(16),
                            mainAxisExtent: getHeight(210),
                          ),
                          itemCount: 2,
                          itemBuilder: (context, index) {
                            return Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                width: 150,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                            );
                          }),
                    );
                  } else if (controller.isError.value) {
                    return Expanded(
                      child: Center(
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
                              onPressed: controller.getProducts,
                              icon: const Icon(Icons.replay_outlined),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (controller.filteredProducts.isEmpty) {
                    return Expanded(
                      child: Center(
                        child: Text(
                          "No products found. Add your first product and start renting!",
                          style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  return Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: getHeight(16),
                          crossAxisSpacing: getWidth(16),
                          mainAxisExtent: getHeight(215)),
                      itemCount: controller.filteredProducts.length == 1
                          ? 1
                          : controller.filteredProducts.length == 2
                              ? 2
                              : 2,
                      itemBuilder: (context, index) {
                        return ProductTileRenter(
                          product: controller.filteredProducts[index],
                          isRenter: true,
                        );
                      },
                    ),
                  );
                }),
              ],
            ),
            // Positioned(
            //   bottom: getHeight(16),
            //   right: 0,
            //   child: Align(
            //     alignment: Alignment.centerRight,
            //     child: InkWell(
            //       onTap: () {
            //         Get.toNamed(kChatDetailScreenRoute, arguments: {
            //           'id': "admin",
            //           'name': "Customer Support",
            //           'imageUrl': "",
            //         });
            //       },
            //       child: Image.asset(
            //         kSupportIcon,
            //         height: getHeight(82),
            //         width: getWidth(99),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget statsContainer({
    required String iconPath,
    required String title,
    required String subtitle,
    required Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: getHeight(101),
        width: getWidth(110),
        padding: EdgeInsets.symmetric(vertical: getHeight(10)),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath,
              height: getHeight(20),
              width: getWidth(20),
            ),
            SizedBox(height: getHeight(5)),
            Text(title,
                style: AppStyles.whiteTextStyle().copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    fontFamily: 'SFProDisplay')),
            SizedBox(height: getHeight(15)),
            Text(subtitle,
                style: AppStyles.whiteTextStyle().copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                    fontFamily: 'SFProDisplay')),
          ],
        ),
      ),
    );
  }
}
