// ignore_for_file: unnecessary_null_comparison

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/admin_end/user_management/controller/user_management_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserDetailScreen extends StatelessWidget {
  final UserModel user = Get.arguments as UserModel;

  UserDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Detail", textColor: kBlackColor, fontFamily: 'ClashDisplay'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(13)),
            Center(
              child: CircleAvatar(
              radius: 45,
              backgroundImage: user.profilePic != null &&
                      user.profilePic.isNotEmpty
                  ? CachedNetworkImageProvider(user.profilePic) as ImageProvider
                  : null,
              child: (user.profilePic == null || user.profilePic.isEmpty)
                  ? const Icon(Icons.person, size: 40, color: Colors.grey)
                  : null,
            ),
            ),
            SizedBox(height: getHeight(26)),
            Text(
              "User Name",
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: getHeight(8)),
            CustomTextField(
              hintText: "User Name",
              controller: TextEditingController(text: user.name),
              readOnly: true,
            ),
            SizedBox(height: getHeight(10)),
            Text(
              "Email",
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: getHeight(8)),
            CustomTextField(
              hintText: "Email",
              controller: TextEditingController(text: user.email),
              readOnly: true,
            ),
            SizedBox(height: getHeight(10)),
            Text(
              "Contact",
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: getHeight(8)),
            CustomTextField(
              hintText: "Contact",
              controller: TextEditingController(text: user.phoneNumber),
              readOnly: true,
            ),
            SizedBox(height: getHeight(10)),
            Text(
              "Location",
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: getHeight(8)),
            CustomTextField(
              hintText: "Location",
              controller: TextEditingController(text: user.location),
              readOnly: true,
              suffix: const Icon(
                Icons.location_pin,
                color: kDarkGreyColor,
              ),
            ),
            SizedBox(height: getHeight(10)),
            Text(
              "Bio",
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: getHeight(8)),
            CustomTextField(
              hintText: "Bio",
              controller: TextEditingController(text: user.bio),
              readOnly: true,
            ),
            SizedBox(height: getHeight(79)),
            CustomButton(
              title: "Suspend",
              onTap: () {
                final UserManagementController controller = Get.find();
                controller.suspendUser(user.userId,"suspended",user);
                Get.close(1);
              },
            ),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }
}
