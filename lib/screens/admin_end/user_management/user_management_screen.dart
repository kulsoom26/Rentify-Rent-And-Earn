import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/user_management_widget.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/screens/admin_end/user_management/controller/user_management_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserManagementScreen extends GetView<UserManagementController> {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'User Management'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(30)),
            CustomTextField(
              height: 48,
              hintText: "Search any user here",
              hintColor: kGreyShade7Color.withOpacity(0.7),
              fillColor: kGreyShade13Color,
              borderColor: kGreyShade13Color,
              borderRadius: 22,
              prefix: Icon(
                Icons.search,
                color: kGreyShade7Color.withOpacity(0.7),
              ),
              onChanged: controller.searchUsersByName,
              controller: TextEditingController(),
            ),
            SizedBox(height: getHeight(29)),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredUsers.isEmpty) {
                return Center(
                  child: Text(
                    "No users available",
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
                  ),
                );
              }

              return Expanded(
                child: ListView.builder(
                  itemCount: controller.filteredUsers.length,
                  itemBuilder: (context, index) {
                    final user = controller.filteredUsers[index];
                    return UserRequestWidget(
                        user: controller.filteredUsers[index],
                        onSuspend: () => showSuspendUserDialog(context, user));
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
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
                  // controller.rejectUser(user);
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> showSuspendUserDialog(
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
              Text('Suspend User',
                  style: AppStyles.greyTextStyle()
                      .copyWith(fontSize: 20.sp, color: kBlackShadeColor)),
              SizedBox(height: getHeight(12)),
              Text(
                'Are you sure you want to Suspend this\nuser?',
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
                  controller.suspendUser(user.userId, "suspended", user);
                  Get.back(result: "suspended");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
