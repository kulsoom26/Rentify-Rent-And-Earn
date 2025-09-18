import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/utils/app_colors.dart';

class ListingWidget extends StatelessWidget {
  final ProductDetailModel product;
  final VoidCallback? onAccept;
  // final VoidCallback? onReject;

  const ListingWidget({
    super.key,
    required this.product,
    this.onAccept,
    // this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(kProductDetailScreenRoute, arguments: product);
      },
      child: Container(
        width: getWidth(160),
        height: getHeight(265),
        margin: EdgeInsets.only(right: getWidth(16), bottom: getHeight(5)),
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(12), vertical: getHeight(12)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Center(
                  child: product.images.isNotEmpty
                      ? SizedBox(
                          height: 100,
                          width: 100,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: CachedNetworkImage(
                              imageUrl: product.images.first,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Center(
                                child: Icon(Icons.error,
                                    size: 70, color: Colors.red),
                              ),
                            ),
                          ))
                      : Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20)),
                          child: const Icon(Icons.image,
                              size: 70, color: Colors.grey),
                        ),
                ),
                // InkWell(
                //   onTap: onReject,
                //   child: Container(
                //     height: getHeight(16),
                //     width: getWidth(16),
                //     margin: EdgeInsets.only(right: getWidth(8)),
                //     decoration: BoxDecoration(
                //         shape: BoxShape.circle,
                //         border: Border.all(color: kBlackShadeColor)),
                //     child: Center(
                //         child: Icon(Icons.close,
                //             color: kBlackShadeColor, size: 15.sp)),
                //   ),
                // ),
              ],
            ),
            SizedBox(height: getHeight(14)),
            Text(product.creator.name,
                style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
            SizedBox(height: getHeight(7)),
            Text(product.name,
                style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
            SizedBox(height: getHeight(11)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$${product.priceTotal}",
                    style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 15.sp, fontWeight: FontWeight.w700)),
                product.status == 'Active'
                    ? Container(
                        height: getHeight(22),
                        width: getWidth(23),
                        decoration: BoxDecoration(
                            gradient: const LinearGradient(
                                colors: [kPrimaryColor, kSecondaryColor],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter),
                            borderRadius: BorderRadius.circular(5)),
                        child: Icon(
                          Icons.arrow_forward,
                          color: kWhiteColor,
                          size: 18.sp,
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
            product.status == 'pending'
                ? SizedBox(height: getHeight(23))
                : const SizedBox.shrink(),
            product.status == 'pending'
                ? CustomButton(
                    height: 25,
                    width: 131,
                    borderRadius: 5,
                    title: 'Approve',
                    textSize: 14,
                    onTap: onAccept,
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
