import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/controller/rentee_profile_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final RenteeProfileController profileController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    profileController.getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: 'Personal Details',
          onBackButtonTap: () {
            Get.back();
          }),
      body: Obx(() => profileController.isLoadingProfile.value
          ? const Center(
              child: CircularProgressIndicator(
                color: kPrimaryColor,
              ),
            )
          : SingleChildScrollView(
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
                                  backgroundImage: profileController
                                          .imageUrl.value
                                          .startsWith('/')
                                      ? FileImage(File(
                                          profileController.imageUrl.value))
                                      : profileController.imageUrl.value
                                              .startsWith('http')
                                          ? NetworkImage(
                                              profileController.imageUrl.value)
                                          : AssetImage(kDummy),
                                ),
                                InkWell(
                                  onTap: () {
                                    profileController.changeImage();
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
                          ),
                          SizedBox(height: getHeight(10)),
                          Text('Location',
                              style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 16.sp,
                              )),
                          SizedBox(height: getHeight(8)),
                          CustomTextField(
                              height: 55,
                              controller: profileController.locationController,
                              readOnly: true,
                              hintText: "Location",
                              suffix: const Icon(
                                Icons.location_pin,
                                color: kDarkGreyColor,
                              ),
                              onTap: () async {
                                Get.to(() => SelectLocationScreen())
                                    ?.then((selectedLocation) {
                                  if (selectedLocation != null) {
                                    profileController.locationController.text =
                                        selectedLocation;
                                  }
                                });
                              }),
                          SizedBox(height: getHeight(10)),
                          Text('Bio',
                              style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 16.sp,
                              )),
                          SizedBox(height: getHeight(8)),
                          CustomTextField(
                            controller: profileController.bioController,
                            hintText: "Bio",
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
                                  onTap: () {
                                    profileController.changeImage1();
                                  },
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
                              InkWell(
                                  onTap: () {
                                    profileController.imageUrl1.value = "";
                                  },
                                  child: Icon(
                                    Icons.delete_forever_rounded,
                                    color: kGreyShadeColor,
                                    size: 22.sp,
                                  ))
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
                                  title: "Save",
                                  onTap: () {
                                    profileController.updateProfile();
                                  },
                                )),
                          SizedBox(height: getHeight(16)),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            )),
    );
  }
}
