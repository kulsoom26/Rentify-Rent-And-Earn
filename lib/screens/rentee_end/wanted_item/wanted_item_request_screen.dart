import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/calendar_dialog.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/rentee_end/wanted_item/controller/wanted_item_request_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class WantedItemRequestScreen extends StatelessWidget {
  final WantedItemRequestController controller = Get.find();

  WantedItemRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: 'Wanted Item',
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(35)),
              Text('Item Title',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                  )),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                controller: controller.titleController,
                hintText: "Item Title",
              ),
              SizedBox(height: getHeight(10)),
              Text('Description',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                  )),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                controller: controller.descriptionController,
                hintText: "Description",
              ),
              SizedBox(height: getHeight(10)),
              Text(
                "Category",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              Container(
                height: getHeight(50),
                padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: kGreyShade1Color,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: kGreyShade2Color)),
                child: Obx(
                  () {
                    return DropdownButton<CategoryModel>(
                      hint: Text("Select Category",
                          style: AppStyles.greyTextStyle()),
                      isExpanded: true,
                      underline: const SizedBox(),
                      value: controller.categories.isNotEmpty
                          ? controller.selectedCategory.value ??
                              controller.categories.first
                          : null,
                      onChanged: (CategoryModel? selectedCategory) {
                        if (selectedCategory != null) {
                          controller.onCategorySelected(selectedCategory);
                        }
                      },
                      items: controller.categories
                          .map<DropdownMenuItem<CategoryModel>>(
                        (CategoryModel category) {
                          return DropdownMenuItem<CategoryModel>(
                            value: category,
                            child: Text(category.name,
                                style: AppStyles.greyTextStyle()),
                          );
                        },
                      ).toList(),
                    );
                  },
                ),
              ),
              SizedBox(height: getHeight(10)),
              Text('Date Needed',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                  )),
              SizedBox(height: getHeight(8)),
              Obx(() => CustomTextField(
                  hintText: "Select Date",
                  controller: TextEditingController(
                      text: controller.selectedDate.value != null
                          ? DateFormat('MMM dd, yyyy')
                              .format(controller.selectedDate.value!)
                          : ""),
                  readOnly: true,
                  suffix: const Icon(
                    Icons.calendar_month,
                    color: kDarkGreyColor,
                  ),
                  onTap: () async {
                    await showDialog(
                      context: context,
                      builder: (context) => SingleDateCalendarDialog(
                        initialSelectedDate:
                            controller.selectedDate.value != null
                                ? controller.selectedDate.value!
                                : DateTime.now(),
                        onDateSelected: (selectedDate) {
                          controller.selectedDate.value = selectedDate;
                          print(
                              controller.selectedDate.value!.toIso8601String());
                        },
                      ),
                    );
                  })),
              SizedBox(height: getHeight(10)),
              Text('Location',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                  )),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                  height: 55,
                  controller: controller.locationController,
                  hintText: "Location",
                  readOnly: true,
                  suffix: const Icon(
                    Icons.location_pin,
                    color: kDarkGreyColor,
                  ),
                  onTap: () async {
                    Get.to(() =>  SelectLocationScreen())
                        ?.then((selectedLocation) {
                      if (selectedLocation != null) {
                        controller.locationController.text = selectedLocation;
                        controller.getLatLong(selectedLocation);
                      }
                    });
                  }),
              SizedBox(height: getHeight(10)),
              Text('Upload Relevant Photos',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                  )),
              SizedBox(height: getHeight(20)),
              InkWell(
                onTap: controller.changeImage,
                child: Row(
                  children: [
                    Container(
                      height: getHeight(50),
                      width: getWidth(50),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: kGreyColor)),
                      child: Center(
                        child: Image.asset(
                          kUploadIcon,
                          height: getHeight(18),
                          width: getWidth(18),
                          color: kGreyColor,
                        ),
                      ),
                    ),
                    SizedBox(width: getWidth(16)),
                    Text('Upload Photo',
                        style: AppStyles.greyTextStyle().copyWith(
                          fontSize: 14.sp,
                        )),
                  ],
                ),
              ),
              SizedBox(height: getHeight(15)),
              Obx(() {
                return controller.uploadedImages.isEmpty
                    ? Container()
                    : SizedBox(
                        height: getHeight(100),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.uploadedImages.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.only(right: getWidth(10)),
                              child: Image.file(
                                File(controller.uploadedImages[index]),
                                height: getHeight(80),
                                width: getWidth(80),
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        ),
                      );
              }),
              SizedBox(height: getHeight(53)),
              Obx(() => controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: kPrimaryColor,
                      ),
                    )
                  : CustomButton(
                      title: 'Post Request',
                      onTap: () {
                        controller.addWantedItem();
                      },
                    )),
              SizedBox(height: getHeight(20))
            ],
          ),
        ),
      ),
    );
  }
}
