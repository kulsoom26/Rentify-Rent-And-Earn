import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/product_tile.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/screens/rentee_end/my_products/controller/my_product_controller.dart';
import 'package:rental_app/screens/rentee_end/rentee_bottom_bar/controller/rentee_bottom_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class MyProductScreen extends GetView<MyProductController> {
  const MyProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(60)),
                Center(
                  child: Text(
                    'My Products',
                    style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: kBlackColor),
                  ),
                ),
                SizedBox(
                  height: getHeight(10),
                ),
                SizedBox(height: getHeight(5)),
                const Center(
                  child: Text("All items listed by you is displayed here.",
                      textAlign: TextAlign.center),
                ),
                SizedBox(
                  height: getHeight(20),
                ),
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
                  prefix: Icon(
                    Icons.search,
                    color: kGreyShade7Color.withOpacity(0.7),
                  ),
                ),
                SizedBox(height: getHeight(10)),
                Text(
                  'Products',
                  style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'ClashDisplay'),
                ),
                Obx(() {
                  if (controller.isLoading.value) {
                    return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: getHeight(16),
                          crossAxisSpacing: getWidth(16),
                          mainAxisExtent: getHeight(210),
                        ),
                        itemCount: 4,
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
                        });
                  } else if (controller.isError.value) {
                    return Center(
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
                    );
                  } else if (controller.filteredProducts.isEmpty) {
                    return SizedBox(
                      height: getHeight(300),
                      child: Center(
                        child: Text(
                          "No products",
                          style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  return GridView.builder(
                    padding: EdgeInsets.symmetric(
                        vertical: getHeight(5), horizontal: getWidth(5)),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: getHeight(16),
                        crossAxisSpacing: getWidth(16),
                        mainAxisExtent: getHeight(215)),
                    itemCount: controller.filteredProducts.length,
                    itemBuilder: (context, index) {
                      final productIndex = controller.filteredProducts[index];
                      final product = Product(
                          id: productIndex.id,
                          name: productIndex.name,
                          priceTotal: productIndex.priceTotal,
                          priceDeposit: productIndex.priceDeposit,
                          requestCount: 0,
                          images: productIndex.images);
                      return InkWell(
                        onTap: () {
                          Get.toNamed(kSingleProductDetailScreenRoute,
                              arguments: product.id);
                        },
                        child: ProductTile(
                          product: product,
                          isHome: true,
                        ),
                      );
                      //controller.filteredProducts[index]);
                    },
                  );
                }),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: getWidth(10)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomButton(
                  title: "Add New Product",
                  onTap: () {
                    controller.switchRole();
                  },
                ),
              SizedBox(height: getHeight(16)),
              CustomButton(
                title: "Wanted Item",
                onTap: () {
                Get.find<RenteeBottomNavController>().changeTab(2);
                },
                colors: const [kBgColor, kBgColor],
                borderColor: kPrimaryColor,
                textColor: kPrimaryColor,
              ),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }
}
