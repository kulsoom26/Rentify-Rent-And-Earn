// ignore_for_file: unnecessary_null_comparison

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/user_model.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/utils/app_colors.dart';

class UserRequestWidget extends StatelessWidget {
  final UserModel user;
  final VoidCallback? onSuspend;

  const UserRequestWidget({
    super.key,
    required this.user,
    this.onSuspend,
  });

  @override
  Widget build(BuildContext context) {
    print(user.image);
    return GestureDetector(
      onTap: () {
        Get.toNamed(kUserDetailScreenRoute, arguments: user);
       
      },
      child: Container(
        width: getWidth(343),
        margin: EdgeInsets.only(bottom: getHeight(16)),
        padding: EdgeInsets.only(
            left: getWidth(23),
            right: getWidth(4),
            bottom: getHeight(4),
            top: getHeight(10)),
        decoration: BoxDecoration(
          color: kWhiteColor,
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
        child: Row(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: user.profilePic != null &&
                      user.profilePic.isNotEmpty
                  ? CachedNetworkImageProvider(user.profilePic) as ImageProvider
                  : null,
              child: (user.profilePic == null || user.profilePic.isEmpty)
                  ? const Icon(Icons.person, size: 40, color: Colors.grey)
                  : null,
            ),
            SizedBox(width: getWidth(48)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // // user.status != 'approved'
                  // //     ?
                  // Align(
                  //         alignment: Alignment.centerRight,
                  //         child: GestureDetector(
                  //           // onTap: onReject,
                  //           child: Container(
                  //             height: getHeight(15),
                  //             width: getWidth(15),
                  //             margin: EdgeInsets.only(right: getWidth(8)),
                  //             decoration: BoxDecoration(
                  //                 shape: BoxShape.circle,
                  //                 border: Border.all(color: kBlackShadeColor)),
                  //             child: Center(
                  //                 child: Icon(Icons.close,
                  //                     color: kBlackShadeColor, size: 15.sp)),
                  //           ),
                  //         ),
                  //       ),
                  //     // : SizedBox(
                  //     //     height: getHeight(15),
                  //     //   ),
                  Text(user.name,
                      style:
                          AppStyles.blackTextStyle().copyWith(fontSize: 16.sp)),
                  SizedBox(height: getHeight(4)),
                  Text(user.userRole.join(", "),
                      style:
                          AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
                  SizedBox(height: getHeight(4)),
                  // Text("Status: ${user.status}",
                  Text("Status: ${user.status}",
                      style:
                          AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
                  SizedBox(height: getHeight(6)),
                  CustomButton(
                    height: 25,
                    width: 74,
                    colors: const [kPrimaryColor, kPrimaryColor],
                    title: 'Suspend',
                    textSize: 14,
                    onTap: onSuspend,
                  ),
                  SizedBox(height: getHeight(4)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("View Detail",
                            style: AppStyles.greyTextStyle()
                                .copyWith(fontSize: 10.sp)),
                        Icon(
                          Icons.double_arrow_rounded,
                          size: 14.sp,
                          color: kGreyColor,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
