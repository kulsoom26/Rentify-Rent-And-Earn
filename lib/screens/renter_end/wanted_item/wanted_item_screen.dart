import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/renter_end/wanted_item/controller/wanted_item_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class WantedItemScreen extends StatelessWidget {
  final WantedItemsController controller = Get.find();

  WantedItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'Wanted Items', textColor: kBlackColor),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(24)),
                Text(
                  'These are the items requested by other users, if you have them feel free to list them and multiply your earnings',
                  textAlign: TextAlign.center,
                  style: AppStyles.greyTextStyle(),
                ),
                SizedBox(height: getHeight(10)),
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
                      Get.toNamed(kProductsFilterScreenRoute, arguments: {"isWantedScreen":true});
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
                  'Active  Requests',
                  style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'ClashDisplay'),
                ),
                SizedBox(height: getHeight(16)),
                Expanded(
                    child: Obx(
                  () => controller.isLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: kPrimaryColor,
                          ),
                        )
                      : controller.filteredBookings.isEmpty
                          ? const Center(
                              child: Text("No wanted items"),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: controller.filteredBookings.length,
                              itemBuilder: (context, index) {
                                final wantedProduct =
                                    controller.filteredBookings[index];
                                String dateString = wantedProduct.dateNeeded;
                                DateTime parsedDate =
                                    DateTime.parse(dateString);
                                String formattedDate =
                                    DateFormat('MM/dd/yyyy').format(parsedDate);

                                return Container(
                                  width: getWidth(343),
                                  height: getHeight(184),
                                  margin:
                                      EdgeInsets.only(bottom: getHeight(16)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(20),
                                      vertical: getHeight(12)),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: kPrimaryColor.withOpacity(0.05),
                                        blurRadius: 3.2,
                                        spreadRadius: 0,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Center(
                                            child: wantedProduct
                                                    .images.isNotEmpty
                                                ? Image.network(
                                                    wantedProduct.images[0],
                                                    height: getHeight(90),
                                                    width: getWidth(90),
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        const Icon(Icons.image),
                                                  )
                                                : Container(
                                                    height: getHeight(90),
                                                    width: getWidth(90),
                                                    color: Colors
                                                        .grey, // Placeholder if no image available
                                                    child: const Icon(
                                                        Icons.image,
                                                        size: 40,
                                                        color: Colors.white),
                                                  ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: getWidth(10)),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(wantedProduct.itemName,
                                                    style: AppStyles
                                                            .blackTextStyle()
                                                        .copyWith(
                                                            fontSize: 16.sp,
                                                            fontFamily:
                                                                'SFProDisplay')),
                                                SizedBox(height: getHeight(4)),
                                                SizedBox(

width: getWidth(200),                                                  child: Text(
                                                    wantedProduct.description,
                                                    style: AppStyles
                                                            .greyTextStyle()
                                                        .copyWith(
                                                            fontSize: 13.sp,
                                                            fontFamily:
                                                                'SFProDisplay'),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(height: getHeight(4)),
                                                SizedBox(
                                                  width: getWidth(120),
                                                  child: Text(
                                                    wantedProduct.customer,
                                                    
                                                    style: AppStyles
                                                            .greyTextStyle()
                                                        .copyWith(
                                                            fontSize: 13.sp,
                                                            fontFamily:
                                                                'SFProDisplay'),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(height: getHeight(15)),
                                                Text(formattedDate,
                                                    style: AppStyles
                                                            .blackTextStyle()
                                                        .copyWith(
                                                            fontSize: 18.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontFamily:
                                                                'ClashDisplay')),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: getHeight(15)),
                                      CustomButton(
                                          height: 40,
                                          textSize: 16,
                                          title: 'List Item',
                                          onTap: () {
                                            Get.toNamed(kAddNewItemScreenRoute, arguments: {
                                              "name":wantedProduct.itemName,
                                              "category":wantedProduct.category,
                                              "description":wantedProduct.description,
                                              "images": wantedProduct.images,
                                              "location":wantedProduct.customer,
                                            });
                                          })
                                    ],
                                  ),
                                );
                              },
                            ),
                )),
                SizedBox(height: getHeight(20)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
