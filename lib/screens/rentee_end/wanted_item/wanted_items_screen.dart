import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/screens/rentee_end/wanted_item/controller/wanted_item_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class WantedItemsScreen extends StatefulWidget {
  const WantedItemsScreen({super.key});

  @override
  State<WantedItemsScreen> createState() => _WantedItemsScreenState();
}

class _WantedItemsScreenState extends State<WantedItemsScreen> {
  final WantedItemController controller = Get.put(WantedItemController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getWantedItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(height: getHeight(60)),
              Center(
                child: Text(
                  'Wanted Item',
                  style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: kBlackColor),
                ),
              ),
              SizedBox(
                height: getHeight(10),
              ),
              const Center(
                child: Text(
                    "Here you can request any items you'd like. Other renters will be notified and will let you know if they have your requested item",
                    textAlign: TextAlign.center),
              ),
              SizedBox(height: getHeight(25)),
              Text(
                'My Requests',
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'ClashDisplay'),
              ),
              SizedBox(height: getHeight(16)),
              Container(
                  decoration: BoxDecoration(
                      color: kGreyShade8Color,
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 171,
                              title: "My Requests",
                              onTap: controller.showMyRequests,
                              colors: controller.isMyRequestSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade8Color, kGreyShade8Color],
                              textColor: controller.isMyRequestSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                      
                      Expanded(
                        child: Obx(() => CustomButton(
                              height: 38,
                              width: 171,
                              title: "Other Requests",
                              onTap: controller.showOtherRequests, 
                              colors: !controller.isMyRequestSelected.value
                                  ? [kPrimaryColor, kPrimaryColor]
                                  : [kGreyShade8Color, kGreyShade8Color],
                              textColor: !controller.isMyRequestSelected.value
                                  ? kWhiteColor
                                  : kGreyShade12Color,
                              textSize: 14,
                            )),
                      ),
                    ],
                  ),
                ),
              SizedBox(height: getHeight(10),),
              Expanded(
                  child: Obx(
                () => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: kPrimaryColor,
                        ),
                      )
                    : controller.wantedProducts.isEmpty
                        ? const Center(
                            child: Text("No wanted items"),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: controller.wantedProducts.length,
                            itemBuilder: (context, index) {
                              final wantedProduct =
                                  controller.wantedProducts[index];
                              String dateString = wantedProduct.dateNeeded;
                              DateTime parsedDate = DateTime.parse(dateString);
                              String formattedDate =
                                  DateFormat('MM/dd/yyyy').format(parsedDate);

                              return Container(
                                width: getWidth(343),
                                height: wantedProduct.customer !=
                                        controller.user.value!.userId
                                    ? getHeight(168)
                                    : getHeight(128),
                                margin: EdgeInsets.only(bottom: getHeight(16)),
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
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Center(
                                      child: wantedProduct.images.isNotEmpty
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              child: Image.network(
                                                wantedProduct.images[0],
                                                height: getHeight(90),
                                                width: getWidth(90),
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    const Icon(Icons.image),
                                              ),
                                            )
                                          : Container(
                                              height: getHeight(90),
                                              width: getWidth(90),
                                              color: Colors.grey,
                                              child: const Icon(Icons.image,
                                                  size: 40,
                                                  color: Colors.white),
                                            ),
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.only(left: getWidth(10)),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(wantedProduct.itemName,
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 16.sp,
                                                      fontFamily:
                                                          'SFProDisplay')),
                                          SizedBox(height: getHeight(4)),
                                          SizedBox(
                                            width: getWidth(190),
                                            child: Text(
                                              wantedProduct.description,
                                              maxLines: 1,
                                              style: AppStyles.greyTextStyle()
                                                  .copyWith(
                                                      fontSize: 13.sp,
                                                      fontFamily:
                                                          'SFProDisplay',
                                                      overflow: TextOverflow
                                                          .ellipsis),
                                            ),
                                          ),
                                          SizedBox(height: getHeight(4)),
                                          SizedBox(
                                            width: getWidth(190),
                                            child: Text(
                                              wantedProduct.updatedAt,
                                              maxLines: 1,
                                              style: AppStyles.greyTextStyle()
                                                  .copyWith(
                                                      fontSize: 13.sp,
                                                      fontFamily:
                                                          'SFProDisplay',
                                                      overflow: TextOverflow
                                                          .ellipsis),
                                            ),
                                          ),
                                          SizedBox(height: getHeight(15)),
                                          Text(formattedDate,
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 18.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontFamily:
                                                          'ClashDisplay')),
                                          if (wantedProduct.customer !=
                                              controller.user.value!.userId)
                                            SizedBox(height: getHeight(5)),
                                          if (wantedProduct.customer !=
                                              controller.user.value!.userId)
                                            CustomButton(
                                              width: getWidth(100),
                                              height: getHeight(30),
                                              title: 'Chat',
                                              icon: kChat1Icon,
                                              onTap: () {
                                                Get.toNamed(
                                                    kChatDetailScreenRoute,
                                                    arguments: {
                                                      'id': wantedProduct
                                                          .customer,
                                                      'name': controller
                                                          .user.value!.name,
                                                      'imageUrl': controller
                                                          .user.value!.image,
                                                    });
                                              },
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
              )),
              SizedBox(height: getHeight(16)),
              CustomButton(
                  title: 'Request an Item',
                  onTap: () {
                    Get.toNamed(kWantedItemReqScreenRoute);
                  }),
              SizedBox(height: getHeight(30)),
            ])));
  }
}
