import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/renter_end/renter_profile/controller/renter_profile_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RenterProfileScreen extends StatelessWidget {
  final RenterProfileController profileController = Get.find();

  RenterProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'Personal Details'),
      body: Obx(
        ()=> profileController.isLoadingProfile.value
          ? const Center(
              child: CircularProgressIndicator(
                color: kPrimaryColor,
              ),
            )
          :  SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: getHeight(24)),
                      Center(
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage:
                                  profileController.imageUrl.value.startsWith('/')
                                      ? FileImage(
                                          File(profileController.imageUrl.value))
                                      : profileController.imageUrl.value == ''
                                          ? AssetImage(kDummy)
                                          : NetworkImage(
                                              profileController.imageUrl.value),
                            ),
                            Obx(() => profileController.isEditMode.value
                                ? InkWell(
                                    onTap: () {
                                      if (profileController.isEditMode.value) {
                                        profileController.changeImage();
                                      }
                                    },
                                    child: Container(
                                      height: getHeight(32),
                                      width: getWidth(32),
                                      decoration: const BoxDecoration(
                                          color: kPrimaryColor,
                                          shape: BoxShape.circle),
                                      child: Center(
                                        child: Image.asset(
                                          kCameraIcon,
                                          height: getHeight(19),
                                          width: getWidth(19),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink()),
                          ],
                        ),
                      ),
                      SizedBox(height: getHeight(26)),
                      Text('Name',
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp,
                          )),
                      SizedBox(height: getHeight(8)),
                      CustomTextField(
                        controller: profileController.nameController,
                        hintText: "Name",
                        readOnly: !profileController.isEditMode.value,
                      ),
                      SizedBox(height: getHeight(10)),
                      Text('Location',
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp,
                          )),
                      SizedBox(height: getHeight(8)),
                      CustomTextField(
                        controller: profileController.locationController,
                        hintText: "Location",
                        readOnly: !profileController.isEditMode.value,
                        suffix: const Icon(
                          Icons.location_pin,
                          color: kDarkGreyColor,
                        ),
                        onTap: profileController.isEditMode.value
                            ? () async {
                                Get.to(() => SelectLocationScreen())
                                    ?.then((selectedLocation) {
                                  if (selectedLocation != null) {
                                    profileController.locationController.text =
                                        selectedLocation;
                                  }
                                });
                              }
                            : null,
                      ),
                      SizedBox(height: getHeight(10)),
                      Text('Bio',
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp,
                          )),
                      SizedBox(height: getHeight(8)),
                      CustomTextField(
                        controller: profileController.bioController,
                        hintText: "Bio",
                        readOnly: !profileController.isEditMode.value,
                      ),
                       SizedBox(height: getHeight(10)),
                          Text('Driving License',
                              style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 16.sp,
                              )),
                          SizedBox(height: getHeight(8)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                  onTap:profileController.isEditMode.value? () {
                                    profileController.changeImage1();
                                  }:(){},
                                  child: Obx(
                                    () => Container(
                                      height: getHeight(50),
                                      width: getWidth(50),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border:
                                            Border.all(color: kPrimaryColor),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: profileController.imageUrl1.value
                                                .startsWith('/')
                                            ? Image.file(
                                                File(profileController
                                                    .imageUrl1.value),
                                                fit: BoxFit.cover,
                                              )
                                            : profileController.imageUrl1.value
                                                    .startsWith('http')
                                                ? Image.network(
                                                    profileController
                                                        .imageUrl1.value,
                                                    fit: BoxFit.cover,
                                                  )
                                                : const Icon(
                                                    Icons.account_box,
                                                    color: kGreyShadeColor,
                                                  ),
                                      ),
                                    ),
                                  )),
                                  Obx(()=> profileController.isEditMode.value? InkWell(
                                  onTap: () {
                                    profileController.imageUrl1.value = "";
                                  },
                                  child: Icon(
                                    Icons.delete_forever_rounded,
                                    color: kGreyShadeColor,
                                    size: 22.sp,
                                  )): const SizedBox.shrink()),
                             
                            ],
                          ),
                      SizedBox(height: getHeight(78)),
                     
                      Obx(() => profileController.isUpdatingProfile.value
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: kPrimaryColor,
                                  ),
                                )
                              : CustomButton(
                                  title:profileController.isEditMode.value ? "Save" : "Edit",
                                  onTap: () {
                                    profileController.isEditMode.value ? profileController.updateProfile() : profileController.toggleEditMode();
                                    
                                  },
                                )),
                      SizedBox(height: getHeight(16)),
                      CustomButton(
                        title: 'Switch to Rentee Profile',
                        onTap: () {
                          Get.offAllNamed(kRenteeBottomBarScreenRoute);
                        },
                      ),
                      SizedBox(height: getHeight(16)),
                      CustomButton(
                        title: "Logout",
                        onTap: () {
                          profileController.logout();
                        },
                        colors: const [kBgColor, kBgColor],
                        borderColor: kPrimaryColor,
                        textColor: kPrimaryColor,
                      ),
                      SizedBox(height: getHeight(30)),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
