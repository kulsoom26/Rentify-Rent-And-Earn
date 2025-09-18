import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/screens/admin_end/chat/all_chats_screen.dart';
import 'package:rental_app/screens/rentee_end/booking/booking_screen.dart';
import 'package:rental_app/screens/rentee_end/my_products/my_product_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_bottom_bar/controller/rentee_bottom_controller.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/rentee_home_screen.dart';
import 'package:rental_app/screens/rentee_end/wanted_item/wanted_items_screen.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/app_styles.dart';

class RenteeBottomBarScreen extends StatefulWidget {
  const RenteeBottomBarScreen({super.key});

  @override
  _RenteeBottomBarScreenState createState() => _RenteeBottomBarScreenState();
}

class _RenteeBottomBarScreenState extends State<RenteeBottomBarScreen> {
  final RenteeBottomNavController navController = Get.put(RenteeBottomNavController());

  final List<Map<String, String>> _tabs = [
    {
      'label': 'Home',
      'selected': kHomeFilledIcon,
      'unselected': kHomeIcon,
    },
    {
      'label': 'My Products',
      'selected': kMyProductIconFilled,
      'unselected': kMyProductIcon,
    },
    {
      'label': 'Wanted Item',
      'selected': kCreateFilledIcon,
      'unselected': kCreateIcon,
    },
    {
      'label': 'Chat',
      'selected': kMessageCircleFilledIcon,
      'unselected': kMessageCircleIcon,
    },
    {
      'label': 'Booking',
      'selected': kCalenderFilledIcon,
      'unselected': kCalenderIcon,
    },
    
  ];

  final pages = [
    const RenteeHomeScreen(),
    const MyProductScreen(),
    const WantedItemsScreen(),
    const AllChatsScreen(),
    const BookingScreen(),
  ];

  

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: pages[navController.selectedIndex.value],
          bottomNavigationBar: BottomAppBar(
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
                        onTap: () => navController.changeTab(idx),
                        behavior: HitTestBehavior.translucent,
                        child: SizedBox(
                          width: getWidth(65),
                          height: getHeight(65),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                navController.selectedIndex.value == idx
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
                                  color: navController.selectedIndex.value == idx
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
                  left: [
                    getWidth(2),
                    getWidth(70),
                    getWidth(143),
                    getWidth(210),
                    getWidth(278)
                  ][navController.selectedIndex.value],
                  child: Image.asset(
                    kMarkIcon,
                    height: getHeight(20),
                    width: getWidth(90),
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
