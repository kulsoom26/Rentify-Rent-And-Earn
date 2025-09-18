import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ProductTileRenter extends StatelessWidget {
  final ProductModelRenter product;
  final bool isRenter;

  const ProductTileRenter(
      {super.key, required this.product, this.isRenter = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isRenter) {
          Get.toNamed(kEditItemScreenRoute,
              arguments: {'product': product, 'isHomePage': true});
        } else {
          Get.toNamed(kSingleProductDetailScreenRoute, arguments: product.id);
        }
      },
      child: Container(
        width: getWidth(160),
        decoration: const BoxDecoration(
          color: kWhiteColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: getHeight(130),
              width: getWidth(160),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: kGreyShade11Color,
                boxShadow: [
                  BoxShadow(
                    color: kPrimaryColor.withOpacity(0.05),
                    offset: const Offset(0, 3),
                    blurRadius: 3.2,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Center(
                child: (product.images.isEmpty || product.images.first.isEmpty)
                    ? const Icon(Icons.image, size: 50, color: Colors.grey)
                    : Hero(
                        tag: 'productImage_${product.id}',
                        child: CachedNetworkImage(
                          imageUrl: product.images.first,
                          placeholder: (context, url) =>
                              const Icon(Icons.image),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                          imageBuilder: (context, imageProvider) => Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit
                                    .contain, 
                              ),
                            ),
                          ),
                          fit: BoxFit
                              .cover, 
                          width: double.infinity, 
                          height: double.infinity,
                        ),
                      ),
              ),
            ),
            SizedBox(height: getHeight(8)),
            Container(
              height: getHeight(20),
              width: getWidth(91),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(29),
                color: kLightGreenColor,
              ),
              child: Center(
                child: Text(
                  'Available Now',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'SFProDisplay',
                    color: kGreenColor,
                  ),
                ),
              ),
            ),
            SizedBox(height: getHeight(8)),
            Flexible(
              child: Text(
                product.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'SFProDisplay'),
              ),
            ),
            SizedBox(height: getHeight(2)),
            Text(
              "\$${product.priceTotal.toString()}",
              style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'SFProDisplay',
                  color: kPrimaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
