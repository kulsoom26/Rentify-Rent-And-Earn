import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/filter_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class FilterScreen extends StatelessWidget {
  final FilterController filterController = Get.find();

  FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Filter",
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(26)),
              Text(
                "Price Range",
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'ClashDisplay'),
              ),
              SizedBox(height: getHeight(12)),
              // Obx(() {
              //   return SliderTheme(
              //     data: SliderTheme.of(context).copyWith(
              //       trackHeight: getHeight(8),
              //       activeTrackColor: kPrimaryColor,
              //       inactiveTrackColor: kGreyShade8Color,
              //       thumbColor: kPrimaryColor,
              //       overlayColor: kPrimaryColor.withOpacity(0.2),
              //     ),
              //     child: RangeSlider(
              //       values: RangeValues(filterController.minPrice.value,
              //           filterController.maxPrice.value),
              //       min: filterController.minPrice.value,
              //       max: filterController.maxPrice.value,
              //       divisions: 100,
              //       labels: RangeLabels(
              //         "\$${filterController.minPrice.value.toInt()}",
              //         "\$${filterController.maxPrice.value.toInt()}",
              //       ),
              //       onChanged: (values) {
              //         filterController.minPrice.value = values.start;
              //         filterController.maxPrice.value = values.end;
              //       },
              //     ),
              //   );
              // }),
              Obx(() {
                return SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: getHeight(8),
                    activeTrackColor: kPrimaryColor,
                    inactiveTrackColor: kGreyShade8Color,
                    thumbColor: kPrimaryColor,
                    overlayColor: kPrimaryColor.withOpacity(0.2),
                  ),
                  child: RangeSlider(
                    values: RangeValues(filterController.minPrice.value,
                        filterController.maxPrice.value),
                    min: 0.0,
                    max: 500000.0,
                    divisions: 10000,
                    labels: RangeLabels(
                      "\$${filterController.minPrice.value.toInt()}",
                      "\$${filterController.maxPrice.value.toInt()}",
                    ),
                    onChanged: (values) {
                      filterController.minPrice.value = values.start;
                      filterController.maxPrice.value = values.end;
                    },
                  ),
                );
              }),
              SizedBox(height: getHeight(24)),
              const Divider(height: 0, color: kGreyShade19Color),
              SizedBox(height: getHeight(24)),
              Text(
                "Category",
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'ClashDisplay'),
              ),
              SizedBox(height: getHeight(12)),
              Obx(() {
                return Wrap(
                  spacing: getWidth(4),
                  runSpacing: getHeight(8),
                  children: filterController.categories.map((category) {
                    return GestureDetector(
                      onTap: () {
                        
                        if (filterController.selectedCategory
                            .contains(category)) {
                          filterController.selectedCategory.remove(category);
                        } else {
                          filterController.selectedCategory.add(category);
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(22), vertical: getHeight(9.5)),
                        decoration: BoxDecoration(
                          color:
                              filterController.selectedCategory.contains(category)
                                  ? kPrimaryColor
                                  : kGreyShade8Color,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          category,
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 14.sp,
                            color: filterController.selectedCategory
                                    .contains(category)
                                ? kWhiteColor
                                : kBlackShade3Color,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              }),
              SizedBox(height: getHeight(24)),
              const Divider(height: 0, color: kGreyShade19Color),
              SizedBox(height: getHeight(18)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Availability",
                    style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'ClashDisplay'),
                  ),
                  Obx(() {
                    return Switch(
                      value: filterController.isAvailable.value,
                      activeColor: kPrimaryColor.withOpacity(0.5),
                      activeTrackColor: kPrimaryColor,
                      inactiveTrackColor: kGreyShade8Color,
                      inactiveThumbColor: kWhiteColor,
                      trackOutlineWidth: const WidgetStatePropertyAll(0),
                      trackOutlineColor:
                          const WidgetStatePropertyAll(kGreyShade9Color),
                      onChanged: (value) {
                        filterController.isAvailable.value = value;
                      },
                    );
                  }),
                ],
              ),
              SizedBox(height: getHeight(18)),
              const Divider(height: 0, color: kGreyShade19Color),
              SizedBox(height: getHeight(24)),
              Text(
                "Location",
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'ClashDisplay'),
              ),
              SizedBox(height: getHeight(12)),
              Obx(() => CustomTextField(
                    height: 53,
                    controller: TextEditingController(
                        text: filterController.location.value),
                    borderColor: kGreyShade8Color,
                    fillColor: kGreyShade8Color,
                    hintText: "Enter location",
                    suffix:
                        const Icon(Icons.location_on, color: kGreyShade20Color),
                    readOnly: true,
                    onTap: () async {
                      Get.to(() =>  SelectLocationScreen())
                          ?.then((selectedLocation) {
                        if (selectedLocation != null) {
                          filterController.location.value = selectedLocation;
                        }
                      });
                    },
                  )),
              SizedBox(height: getHeight(50)),
              Obx(() => filterController.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: kPrimaryColor,
                      ),
                    )
                  : CustomButton(
                      title: "Apply",
                      onTap: () {
                        filterController.applyFilters();
                      })), SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }
}
