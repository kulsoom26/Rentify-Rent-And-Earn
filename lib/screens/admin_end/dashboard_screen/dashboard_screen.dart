import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rental_app/screens/admin_end/chat/all_chats_admin.dart';
import 'package:rental_app/screens/admin_end/dashboard_screen/dashboard_controller.dart';
import 'package:rental_app/screens/admin_end/home/home_screen.dart';
import 'package:rental_app/screens/admin_end/user_management/user_management_screen.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        key: controller.screenKey,
        body: Obx(() {
          return <Widget>[
            const HomeScreen(),
            const UserManagementScreen(),
            const AllChatsAdmin(),
          ][controller.currentIndex.value];
        }),
        bottomNavigationBar: BottomAppBar(
          color: Colors.transparent,
          padding: EdgeInsets.zero,
          // height: getHeight(90),
          elevation: 0,
          child: Container(
            height: getHeight(90),
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: getWidth(17),
            ),
            decoration: const BoxDecoration(
              color: kWhiteColor,
              border: Border(
                top: BorderSide(
                  color: kGreyShade16Color,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.currentIndex.value = 0;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Obx(() {
                        return Image.asset(
                          controller.currentIndex.value == 0
                              ? kHomeFilledIcon
                              : kHomeIcon,
                          height: getHeight(24),
                          width: getWidth(24),
                        );
                      }),
                      SizedBox(
                        height: getHeight(7),
                      ),
                      Obx(() {
                        return Text(
                          "Home",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: controller.currentIndex.value == 0
                                ? kPrimaryColor
                                : kGreyShade17Color,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SFProDisplay',
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    controller.currentIndex.value = 1;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Obx(() {
                        return Image.asset(
                          controller.currentIndex.value == 1
                              ? kUserManagementFilledIcon
                              : kUserManagementIcon,
                          height: getHeight(24),
                          width: getWidth(24),
                        );
                      }),
                      SizedBox(
                        height: getHeight(7),
                      ),
                      Obx(() {
                        return Text(
                          "User Management",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: controller.currentIndex.value == 1
                                ? kPrimaryColor
                                : kGreyShade17Color,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SFProDisplay',
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.currentIndex.value = 2;
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Obx(() {
                            return Image.asset(
                              controller.currentIndex.value == 2
                                  ? kCustomerSupportFilledIcon
                                  : kCustomerSupportIcon,
                              height: getHeight(24),
                              width: getWidth(24),
                            );
                          }),
                          SizedBox(
                            height: getHeight(7),
                          ),
                          Obx(() {
                            return Text(
                              "Support",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: controller.currentIndex.value == 2
                                    ? kPrimaryColor
                                    : kGreyShade17Color,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'SFProDisplay',
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
