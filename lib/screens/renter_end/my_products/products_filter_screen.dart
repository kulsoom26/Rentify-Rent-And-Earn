import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/screens/renter_end/my_products/controller/products_filter_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ProductsFilterScreen extends StatelessWidget {
  final ProductsFilterController filterController = Get.find();

  ProductsFilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "Filter", textColor: kBlackColor),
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
                    max: 50000.0,
                    divisions: 200,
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
                        filterController.selectedCategory.value = category;
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(22), vertical: getHeight(9.5)),
                        decoration: BoxDecoration(
                          color:
                              filterController.selectedCategory.value == category
                                  ? kPrimaryColor
                                  : kGreyShade8Color,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          category,
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 14.sp,
                            color: filterController.selectedCategory.value ==
                                    category
                                ? kWhiteColor
                                : kBlackShade3Color,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              }),
              SizedBox(height:getHeight(100),),
              CustomButton(
                  title: "Apply",
                  onTap: () {
                    bool isWantedScreen =
                        Get.arguments?['isWantedScreen'] ?? false;
                  
          
                    filterController.applyFilters(isWantedScreen: isWantedScreen);
          
                  }),
              SizedBox(height: getHeight(50)),
            ],
          ),
        ),
      ),
    );
  }
}
