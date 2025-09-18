import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart' show CustomButton;
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/product_tile.dart';
import 'package:rental_app/screens/rentee_end/search/controller/category_product_search_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CategoryProductSearchScreen extends StatelessWidget {
  final CategoryProductSearchController controller = Get.put(CategoryProductSearchController());

  CategoryProductSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Search",
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(30)),
            CustomTextField(
              fillColor: kGreyShade8Color,
              borderColor: kGreyShade8Color,
              hintColor: kGreyShade7Color,
              hintText: "Search items here",
              prefix: Icon(
                Icons.search,
                color: kGreyShade7Color.withOpacity(0.7),
              ),
              onChanged: (value) {
                controller.searchQuery.value = value;
                controller.searchProducts();
              },
            ),
            SizedBox(height: getHeight(24)),
            Obx(() => controller.searchQuery.isNotEmpty
                ? Container(
                    decoration: BoxDecoration(
                      color: kGreyShade8Color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: getWidth(15),
                      vertical: getHeight(11),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(() => Text(
                              controller.searchQuery.value,
                              style: AppStyles.blackTextStyle()
                                  .copyWith(fontSize: 14.sp),
                            )),
                        SizedBox(width: getWidth(8)),
                        GestureDetector(
                          onTap: () {
                            controller.searchQuery.value = "";
                          },
                          child: Container(
                            height: getHeight(15),
                            width: getWidth(15),
                            decoration: const BoxDecoration(
                                color: kBlackColor, shape: BoxShape.circle),
                            child: Icon(
                              Icons.close,
                              color: kWhiteColor,
                              size: 15.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink()),
            SizedBox(height: getHeight(24)),
            Obx(() {
              if (controller.searchQuery.isEmpty) {
                return Expanded(
                  child: Center(
                    child: Text(
                      "No Product Found",
                      style:
                          AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                    ),
                  ),
                );
              } else if (controller.isLoading.value) {
                return const Expanded(
                  child: Center(
                      child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  )),
                );
              } else if (controller.allProducts.isEmpty) {
                return Expanded(
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Didn't find what you're looking for, Request the item and be notified when it's available. Let us work for you.",
                        textAlign: TextAlign.center,
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 16.sp),
                      ),
                      SizedBox(
                        height: getHeight(20),
                      ),
                      CustomButton(
                        title: 'Request Product',
                        width: 200,
                        onTap: () async {
                          await Get.toNamed(kWantedItemReqScreenRoute);
                          Get.close(1);
                        },
                      ),
                    ],
                  ),
                );
              }
              return Expanded(
                child: GridView.builder(
                  itemCount: controller.allProducts.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: getWidth(16),
                    mainAxisSpacing: getHeight(16),
                    mainAxisExtent: getHeight(215),
                  ),
                  itemBuilder: (context, index) {
                    final product = controller.allProducts[index];

                    return ProductTile(product: product);
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
