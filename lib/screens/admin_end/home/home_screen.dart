import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/booking_widget.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/report_widget.dart';
import 'package:rental_app/custom_widgets/user_management_widget.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/screens/admin_end/dashboard_screen/dashboard_controller.dart';
import 'package:rental_app/screens/admin_end/home/controller/home_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:rental_app/utils/app_styles.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: getHeight(50),
        title: Image.asset(
          kLogo,
          height: getHeight(38),
          width: getWidth(138),
        ),
        backgroundColor: kBgColor,
        surfaceTintColor: kBgColor,
        elevation: 0,
        actions: [
          InkWell(
            onTap: () {
              Get.toNamed(kAdminNotificationsScreenRoute);
            },
            child: Container(
              height: getHeight(44),
              width: getWidth(44),
              margin: EdgeInsets.only(right: getWidth(16)),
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
              final SessionManagement sessionManagement = SessionManagement();
              sessionManagement.removeSession(
                  token: SessionTokenKeys.kUserTokenKey);
              sessionManagement.removeSession(
                  token: SessionTokenKeys.kUserModelKey);
              sessionManagement.removeSession(
                  token: SessionTokenKeys.kUserDataKey);
              sessionManagement.removeSession(
                  token: SessionTokenKeys.kIsRememberMeKey);
              Get.offAllNamed(kOnBoardingScreenRoute);
            },
            child: Container(
              height: getHeight(44),
              width: getWidth(44),
              margin: EdgeInsets.only(right: getWidth(16)),
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: kGreyShade11Color),
              child: const Center(
                child: Icon(
                  Icons.logout,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: getWidth(19)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            _sectionHeader(false, "Reports", onTap: () {
              
            }),
            _buildListings(),
            _sectionHeader(true,"Booking Management", onTap: () {
              Get.toNamed(
                kBookingManagementScreenRoute,
              );

            }),
            _buildBookings(),
            SizedBox(height: getHeight(33)),
            CustomButton(title: "View Support Message", onTap: () {
              DashboardController cont = Get.put(DashboardController());
              cont.currentIndex.value = 2;
            }),
            SizedBox(height: getHeight(16)),
            CustomButton(
                title: "User Management",
                onTap: () {
                  Get.toNamed(
                    kUserManagementScreenRoute,
                  );
                }),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(bool showView,String title, {Function()? onTap}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: getHeight(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp)),
          showView?
          InkWell(
            onTap: onTap,
            child: Text("View All",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
          ): const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _buildIncomingRequests(BuildContext context) {
    return Obx(() {
      final pendingUsers = controller.incomingRequests
          .where((user) => user.status == "Pending Approval")
          .toList();
      return Column(
        children: pendingUsers.map((user) {
          return UserRequestWidget(
            user: user,
            
          );
        }).toList(),
      );
    });
  }

  Widget _buildListings() {
    
    return Obx(() {
  if (controller.isLoading.value) {
    return SizedBox(
      height: getHeight(263),
      child: const Center(child: CircularProgressIndicator()),
    );
  }

  var pendingReports = controller.products.where((product) => product.status == "pending").toList();

  if (pendingReports.isEmpty) {
    return SizedBox(
      height: getHeight(263),
      child: const Center(child: Text("No pending reports available")),
    );
  }

  return Column(
    children: pendingReports.map((product) {
      return ReportWidget(
        product: product,
        onAccept: () {
        },
        controller: controller,
      );
    }).toList(),
  );
});

  }

  Widget _buildBookings() {
    return Obx(() {
      if (controller.isLoading1.value) {
        return SizedBox(
            height: getHeight(263),
            child: const Center(child: CircularProgressIndicator()));
      }

      if (controller.bookings.isEmpty) {
        return SizedBox(
            height: getHeight(263),
            child: const Center(child: Text("No Bookings available")));
      }

      final activeBookings = controller.bookings
          .where((booking) => (booking.status == "ready" ||
              booking.status == "rentout" ||
              booking.status == "returned"))
          .take(1)
          .toList();
      if (activeBookings.isEmpty) {
        return SizedBox(
            height: getHeight(263),
            child: const Center(child: Text("No Bookings available")));
      }
      return Column(
        children: activeBookings.map((booking) {
          return BookingWidget(booking: booking);
        }).toList(),
      );
    });
  }

  Future<void> showRejectUserDialog(
      BuildContext context, UserModel user) async {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Container(
          width: getWidth(340),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(23), vertical: getHeight(25)),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Reject User',
                  style: AppStyles.greyTextStyle()
                      .copyWith(fontSize: 20.sp, color: kBlackShadeColor)),
              SizedBox(height: getHeight(12)),
              Text(
                'Are you sure you want to Reject this\nuser?',
                style: AppStyles.greyTextStyle()
                    .copyWith(color: kGreyShade10Color),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: getHeight(32)),
              CustomButton(
                  title: 'No',
                  onTap: () {
                    Get.back();
                  }),
              SizedBox(height: getHeight(8)),
              CustomButton(
                title: 'Yes',
                colors: const [kWhiteColor, kWhiteColor],
                borderColor: kPrimaryColor,
                textColor: kPrimaryColor,
                onTap: () {
                  controller.updateUserStatus(user, "Rejected");
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
