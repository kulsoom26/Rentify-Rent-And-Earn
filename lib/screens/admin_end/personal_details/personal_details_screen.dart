import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_error_msg.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/admin_end/personal_details/controller/personal_details_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PersonalDetailsScreen extends GetView<PersonalDetailsController> {
  const PersonalDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: customAppbar(title: 'Personal Details',),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(24)),
              Text(
                "Name",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                  controller: controller.nameController,
                  hintText: 'Enter name',
                  onChanged: (value) {
                    controller.validateName();
                  },
                ),
           
              Obx(() {
                if(controller.nameErrorMsg.isEmpty) {
                  return CustomErrorMsg(errorMsg: controller.nameErrorMsg.value);
                }
                return const SizedBox.shrink();
              }),
              SizedBox(height: getHeight(10)),
              Text(
                "Location",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                height: 53,
                controller: controller.locationController,
                hintText: 'Select location',
                readOnly: true,
                suffix: const Icon(
                  Icons.location_pin,
                  color: kDarkGreyColor,
                ),
                onTap: controller.selectLocation,
              ),
              Obx(() {
                if(controller.locationErrorMsg.isEmpty) {
                  return CustomErrorMsg(errorMsg: controller.locationErrorMsg.value);
                }
                return const SizedBox.shrink();
              }),
              SizedBox(height: getHeight(10)),
              Text(
                "Bio",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                controller: controller.bioController,
                hintText: 'Bio',
                onChanged: (value) {
                  controller.validateBio();
                },
              ),
              Obx(() {
                if(controller.bioErrorMsg.isEmpty) {
                  return CustomErrorMsg(errorMsg: controller.bioErrorMsg.value);
                }
                return const SizedBox.shrink();
              }),
              const Spacer(),
              CustomButton(
                title: 'Next',
                onTap: controller.submit,
              ),
              SizedBox(height: getHeight(60)),
            ],
          ),
        ),
      ),
    );
  }
}
