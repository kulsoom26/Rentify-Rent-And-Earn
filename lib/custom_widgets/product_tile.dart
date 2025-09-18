import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/favourite_controller.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';
import 'package:rental_app/screens/renter_end/my_products/controller/my_products_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../models/product_model.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final bool isRenter;
  final bool isFav;
  final bool isHome;

  ProductTile(
      {super.key,
      required this.product,
      this.isRenter = false,
      this.isFav = false,
      this.isHome = false});

  final RenteeHomeController controller = Get.find();
  final FavouriteController favouriteController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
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
                padding: EdgeInsets.symmetric(
                    horizontal: getWidth(15), vertical: getHeight(4)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: kGreyShade11Color,
                  boxShadow: [
                    BoxShadow(
                        color: kPrimaryColor.withOpacity(0.05),
                        offset: const Offset(0, 3),
                        blurRadius: 3.2,
                        spreadRadius: 0)
                  ],
                ),
                child: Center(
                  child: (product.images == null ||
                          product.images!.isEmpty ||
                          product.images!.first.isEmpty)
                      ? const Icon(Icons.image, size: 50, color: Colors.grey)
                      : Hero(
                          tag: 'productImage_${product.id}',
                          child: CachedNetworkImage(
                              imageUrl: product.images!.first,
                              placeholder: (context, url) =>
                                  const Icon(Icons.image),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                              imageBuilder: (context, imageProvider) =>
                                  Image.network(
                                    product.images!.first,
                                  )),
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
              Text(
                product.name,
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'SFProDisplay'),
              ),
              SizedBox(height: getHeight(5)),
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
        isFav
            ? Positioned(
                top: getHeight(8),
                right: getWidth(8),
                child: InkWell(
                  onTap: () {
                    if (isHome) {
                      controller.toggleFav(id: product.id);
                    } else {
                      favouriteController.toggleFav(id: product.id);
                    }
                  },
                  child: Obx(
                    () => Container(
                        height: getHeight(28),
                        width: getWidth(28),
                        decoration: BoxDecoration(
                          color: controller.favProducts.contains(product.id) ||
                                  favouriteController.favProducts.any(
                                      (element) => element.id == product.id)
                              ? kWhiteColor
                              : kGreyShade29Color.withOpacity(0.4),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            controller.favProducts.contains(product.id) ||
                                    favouriteController.favProducts.any(
                                        (element) => element.id == product.id)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: controller.favProducts
                                        .contains(product.id) ||
                                    favouriteController.favProducts.any(
                                        (element) => element.id == product.id)
                                ? kRedShadeColor
                                : kWhiteColor,
                            size: 17.sp,
                          ),
                        )),
                  ),
                ),
              )
            : const SizedBox.shrink()
      ],
    );
  }
}

class RenterProductTile extends StatelessWidget {
  final ProductModelRenter product;
  final VoidCallback onDelete;

  const RenterProductTile(
      {super.key, required this.product, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: getWidth(160),
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(16), vertical: getHeight(15)),
      decoration: BoxDecoration(
          color: kWhiteColor,
          boxShadow: [
            BoxShadow(
                color: kPrimaryColor.withOpacity(0.05),
                offset: const Offset(0, 3),
                blurRadius: 3.2,
                spreadRadius: 0),
          ],
          borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: getHeight(10)),
          SizedBox(
            height: getHeight(120),
            child: Center(
              child: product.images.first.startsWith("/")
                  ? Image.file(File(
                      product.images.first,
                    ))
                  : Image.network(
                      product.images.first,
                    ),
            ),
          ),
          SizedBox(height: getHeight(10)),
          Text(
            product.name,
            style: AppStyles.blackTextStyle().copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontFamily: 'SFProDisplay'),
          ),
          SizedBox(height: getHeight(5)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${product.priceTotal.toString()}",
                style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'SFProDisplay',
                ),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.toNamed(kEditItemScreenRoute,
                          arguments: {'product': product, 'isHomePage': false});
                    },
                    child: Container(
                      height: getHeight(21),
                      width: getWidth(23),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          gradient: const LinearGradient(
                              colors: [kPrimaryColor, kSecondaryColor])),
                      child: Center(
                        child: Icon(
                          Icons.edit,
                          color: kWhiteColor,
                          size: 18.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: getWidth(5),
                  ),
                  InkWell(
                    onTap: () async {
                      final confirm = await Get.defaultDialog<bool>(
                        title: "Confirm",
                        cancelTextColor: kPrimaryColor,
                        buttonColor: kPrimaryColor,
                        middleText: "Do you want to delete this product?",
                        textConfirm: "Yes",
                        textCancel: "No",
                        confirmTextColor: Colors.white,
                        onConfirm: () {
                          Get.back(result: true);
                        },
                        onCancel: () {
                          Get.back(result: false);
                        },
                      );

                      if (confirm == true) {
                        await Get.find<MyProductsController>()
                            .deleteProductById(product.id!);
                      }
                    },
                    child: Container(
                      height: getHeight(21),
                      width: getWidth(23),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          gradient: const LinearGradient(
                              colors: [kPrimaryColor, kSecondaryColor])),
                      child: Center(
                        child: Icon(
                          Icons.delete,
                          color: kWhiteColor,
                          size: 17.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
