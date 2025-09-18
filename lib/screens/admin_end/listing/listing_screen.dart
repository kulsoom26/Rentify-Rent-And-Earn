import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/listing_widget.dart';
import 'package:rental_app/screens/admin_end/listing/controller/listing_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ListingScreen extends StatelessWidget {
  ListingScreen({super.key});

  final ListingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: 'Listing', textColor: kBlackColor, fontFamily: 'ClashDisplay'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(30)),
            CustomTextField(
              height: 48,
              hintText: "Search any product here",
              hintColor: kGreyShade7Color.withOpacity(0.7),
              fillColor: kGreyShade13Color,
              borderColor: kGreyShade13Color,
              borderRadius: 22,
              prefix: Icon(
                Icons.search,
                color: kGreyShade7Color.withOpacity(0.7),
              ),
              onChanged: (value) {
                controller.searchQuery.value = value;
                controller.searchProducts();
              },
              controller: TextEditingController(),
            ),
            SizedBox(height: getHeight(29)),
            Container(
              decoration: BoxDecoration(
                  color: kGreyShade2Color,
                  borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  Expanded(
                    child: Obx(() => CustomButton(
                          height: 38,
                          width: 171,
                          title: "Pending",
                          onTap: controller.showPendingProducts,
                          colors: controller.isPendingSelected.value
                              ? [kPrimaryColor, kPrimaryColor]
                              : [kGreyShade2Color, kGreyShade2Color],
                          textColor: controller.isPendingSelected.value
                              ? kWhiteColor
                              : kGreyShade12Color,
                          textSize: 14,
                        )),
                  ),
                  Expanded(
                    child: Obx(
                      () => CustomButton(
                        height: 38,
                        width: 171,
                        title: "Active Listings",
                        onTap: controller.showActiveProducts,
                        colors: controller.isPendingSelected.value
                            ? [Colors.grey.shade300, Colors.grey.shade300]
                            : [kPrimaryColor, kPrimaryColor],
                        textColor: controller.isPendingSelected.value
                            ? kGreyShade12Color
                            : kWhiteColor,
                        textSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(24)),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredProducts.isEmpty) {
                return Center(
                  child: Text(
                    "No products available",
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
                  ),
                );
              }

              return Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: getHeight(10),
                      crossAxisSpacing: getWidth(1),
                      mainAxisExtent: controller.isPendingSelected.value
                          ? getHeight(270)
                          : getHeight(224)),
                  itemCount: controller.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = controller.filteredProducts[index];
                    return ListingWidget(
                        product: product,
                        onAccept: product.status == 'pending'
                            ? () {
                          controller.approveProduct(product.id, product, "approved");
                        }
                            : null,
                        );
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
