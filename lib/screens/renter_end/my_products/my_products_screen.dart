import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/product_tile.dart';
import 'package:rental_app/screens/renter_end/my_products/controller/my_products_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class MyProductsScreen extends StatelessWidget {
  final MyProductsController controller = Get.find();

  MyProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(52)),
                CustomTextField(
                  controller: controller.searchController,
                  fillColor: kGreyShade13Color,
                  borderColor: kGreyShade13Color,
                  focusBorderColor: kGreyShade13Color,
                  focusColor: kGreyShade13Color,
                  hintColor: kGreyShade7Color,
                  hintText: "Search products",
                  onChanged: (value) {
                    controller.searchProducts(value);
                  },
                  suffix: InkWell(
                    onTap: () {
                      Get.toNamed(kProductsFilterScreenRoute);
                    },
                    child: Container(
                      height: getHeight(38),
                      width: getWidth(38),
                      margin: EdgeInsets.symmetric(vertical: getHeight(4)),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: kWhiteColor),
                      child: Center(
                        child: Image.asset(
                          kFilterIcon,
                          height: getHeight(16),
                          width: getWidth(16),
                        ),
                      ),
                    ),
                  ),
                  prefix: Icon(
                    Icons.search,
                    color: kGreyShade7Color.withOpacity(0.7),
                  ),
                ),
                SizedBox(height: getHeight(30)),
                Text(
                  'My Products',
                  style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'ClashDisplay'),
                ),
                SizedBox(height: getHeight(5)),
                Obx(() {
                  if (controller.isLoading.value) {
                      return Expanded(
                        child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: getHeight(16),
                              crossAxisSpacing: getWidth(16),
                              mainAxisExtent: getHeight(210),
                            ),
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  width: 150,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                              );
                            }),
                      );
                    } else if (controller.isError.value) {
                      return Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                controller.errorMessage.value,
                                style: AppStyles.blackTextStyle().copyWith(
                                    fontSize: 16.sp, fontWeight: FontWeight.w500),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: getHeight(10)),
                              IconButton(
                                onPressed: controller.getProducts,
                                icon: const Icon(Icons.replay_outlined),
                              ),
                            ],
                          ),
                        ),
                      );
                    } else if (controller.filteredProducts.isEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(
                            "No products found. Add your first product and start renting!",
                            style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 16.sp, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }
                  return Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.symmetric(vertical: getHeight(10)),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: getHeight(16),
                          crossAxisSpacing: getWidth(16),
                          mainAxisExtent: getHeight(222)),
                      itemCount: controller.filteredProducts.length,
                      itemBuilder: (context, index) {
                        print(controller.filteredProducts[index].creator);
                        return RenterProductTile(
                            product: controller.filteredProducts[index],
                            onDelete: (){},
                            );
                      },
                    ),
                  );
                }),
                SizedBox(height: getHeight(25)),
                CustomButton(
                  title: "Add New Product",
                  onTap: () {
                    Get.toNamed(kAddNewItemScreenRoute);
                  },
                ),
                SizedBox(height: getHeight(16)),
                CustomButton(
                  title: "Wanted Item",
                  onTap: () {
                    Get.toNamed(kWantedItemScreenRoute);
                  },
                  colors: const [kBgColor, kBgColor],
                  borderColor: kPrimaryColor,
                  textColor: kPrimaryColor,
                ),
                SizedBox(height: getHeight(20)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
