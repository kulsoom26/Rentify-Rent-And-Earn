import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/screens/admin_end/chat/all_chats_screen.dart';
import 'package:rental_app/screens/renter_end/earning/earnings_screen.dart';
import 'package:rental_app/screens/renter_end/my_products/my_products_screen.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/renter_bookings_screen.dart';
import 'package:rental_app/screens/renter_end/renter_bottom_bar/controller/renter_bottom_bar_controller.dart';
import 'package:rental_app/screens/renter_end/renter_home/renter_home_screen.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/app_styles.dart';

class RenterBottomBarScreen extends StatefulWidget {
  const RenterBottomBarScreen({super.key});

  @override
  _RenterBottomBarScreenState createState() => _RenterBottomBarScreenState();
}

class _RenterBottomBarScreenState extends State<RenterBottomBarScreen> {
  final RenterBottomBarController controller = Get.find();

  final List<Map<String, String>> _tabs = [
    {
      'label': 'Home',
      'selected': kHomeFilledIcon,
      'unselected': kHomeIcon,
    },
    {
      'label': 'My Products',
      'selected': kCreateFilledIcon,
      'unselected': kCreateIcon,
    },
    {
      'label': 'Booking',
      'selected': kCalenderFilledIcon,
      'unselected': kCalenderIcon,
    },
    {
      'label': 'Wallet',
      'selected': kEarningFilledIcon,
      'unselected': kEarningIcon,
    },
    {
      'label': 'Chat',
      'selected': kMessageCircleFilledIcon,
      'unselected': kMessageCircleIcon,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (controller.currentIndex.value) {
          case 0:
            return RenterHomeScreen();
          case 1:
            return MyProductsScreen();

          case 2:
            return RenterBookingsScreen();
          case 3:
            return EarningsScreen();
          case 4:
            return const AllChatsScreen();
          default:
            return RenterHomeScreen();
        }
      }),
      bottomNavigationBar: Obx(() {
        return BottomAppBar(
          color: Colors.transparent,
          padding: EdgeInsetsDirectional.zero,
          height: getHeight(90),
          elevation: 0,
          child: Stack(
            children: [
              Container(
                height: getHeight(90),
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: getWidth(17)),
                decoration: const BoxDecoration(
                  color: kWhiteColor,
                  border: Border(
                      top: BorderSide(color: kGreyShade16Color, width: 1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _tabs.asMap().entries.map((entry) {
                    int idx = entry.key;
                    String selectedImage = entry.value['selected']!;
                    String unselectedImage = entry.value['unselected']!;
                    String label = entry.value['label']!;

                    return GestureDetector(
                    onTap: () => controller.changeIndex(idx),
                    behavior: HitTestBehavior.translucent,
                    child: SizedBox(
                      width: getWidth(65),
                      height: getHeight(65),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            controller.currentIndex.value == idx
                                ? selectedImage
                                : unselectedImage,
                            height: getHeight(24),
                            width: getWidth(24),
                          ),
                          SizedBox(height: getHeight(7)),
                          Text(
                            label,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: controller.currentIndex.value == idx
                                  ? kPrimaryColor
                                  : kGreyShade17Color,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'SFProDisplay',
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Positioned(
                top: getHeight(0),
                left: controller.currentIndex.value == 0
                    ? getWidth(2)
                    : controller.currentIndex.value == 1
                        ? getWidth(70)
                        : controller.currentIndex.value == 2
                            ? getWidth(143)
                            : controller.currentIndex.value == 3
                                ? getWidth(210)
                                : getWidth(278),
                child: Image.asset(
                  kMarkIcon,
                  height: getHeight(20),
                  width: getWidth(90),
                  fit: BoxFit.cover,
                )),
            ],
          ),
        );
      }),
    );
  }
}
