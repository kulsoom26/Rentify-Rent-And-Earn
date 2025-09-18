import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/product_tile.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/controller/rentee_profile_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class RenteeHomeScreen extends StatefulWidget {
  const RenteeHomeScreen({super.key});

  @override
  State<RenteeHomeScreen> createState() => _RenteeHomeScreenState();
}

class _RenteeHomeScreenState extends State<RenteeHomeScreen> {
  final RenteeHomeController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (controller.isLoggedIn.value) {
      controller.getProducts();
      controller.getUserData();
    } else {
      controller.getProductsGeneral();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Obx(
        () => controller.isLoggedIn.value
            ? SizedBox(
                height: getHeight(92),
                width: getWidth(89),
                child: FloatingActionButton(
                  onPressed: () {
                    RenteeProfileController cont =
                        Get.put(RenteeProfileController());
                    cont.switchRole();
                  },
                  backgroundColor: Colors.transparent,
                  elevation: 0.0,
                  focusElevation: 0.0,
                  hoverElevation: 0.0,
                  highlightElevation: 0.0,
                  splashColor: Colors.transparent,
                  child: Image.asset(
                    kSwitchIcon,
                    height: getHeight(112),
                    width: getWidth(129),
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ),
      appBar: AppBar(
        toolbarHeight: getHeight(60),
        title: Image.asset(
          kLogo,
          height: getHeight(38),
          width: getWidth(138),
        ),
        centerTitle: false,
        backgroundColor: kBgColor,
        surfaceTintColor: kBgColor,
        elevation: 0,
        actions: [
          Obx(() {
            if (controller.isLoggedIn.value) {
              return Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.toNamed(kFavProductsScreenRoute);
                    },
                    child: Container(
                      height: getHeight(44),
                      width: getWidth(44),
                      margin: EdgeInsets.only(right: getWidth(10)),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: kGreyShade11Color,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.favorite_border,
                          color: kBlackColor,
                        ),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(kRenteeProfileScreenRoute);
                        },
                        child: Obx(() => CircleAvatar(
                              backgroundImage: controller.user.value !=
                                          null &&
                                      controller
                                          .user.value!.profilePic.isNotEmpty
                                  ? NetworkImage(
                                          controller.user.value!.profilePic)
                                      as ImageProvider
                                  : AssetImage(kDummy),
                              radius: 18,
                              child: controller.user.value == null
                                  ? const CircularProgressIndicator(
                                      color: kPrimaryColor)
                                  : null,
                            )),
                      ),
                      SizedBox(
                        height: getHeight(2),
                      ),
                      Text(
                        'Menu',
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 12.sp),
                      )
                    ],
                  ),
                  SizedBox(width: getWidth(10)),
                  InkWell(
                    onTap: () {
                      Get.toNamed(kRenteeNotificationsScreenRoute);
                    },
                    child: Container(
                      height: getHeight(44),
                      width: getWidth(44),
                      margin: EdgeInsets.only(right: getWidth(16)),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: kGreyShade11Color,
                      ),
                      child: Center(
                        child: Image.asset(
                          kNotificationIcon,
                          height: getHeight(28),
                          width: getWidth(28),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return InkWell(
                onTap: () {
                  Get.toNamed(kOnBoardingScreenRoute);
                },
                child: Container(
                  height: getHeight(34),
                  width: getWidth(94),
                  margin: EdgeInsets.only(
                    right: getWidth(10),
                    bottom: getHeight(10),
                    top: getHeight(10),
                  ),
                  decoration: BoxDecoration(
                    color: kPrimaryColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Text(
                      "Login",
                      style: AppStyles.blackTextStyle()
                          .copyWith(color: kWhiteColor),
                    ),
                  ),
                ),
              );
            }
          })
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: getHeight(25)),
                  CustomTextField(
                    controller: TextEditingController(),
                    fillColor: kGreyShade13Color,
                    borderColor: kGreyShade13Color,
                    focusBorderColor: kGreyShade13Color,
                    focusColor: kGreyShade13Color,
                    hintColor: kGreyShade7Color,
                    hintText: "Search products, brands...",
                    readOnly: true,
                    suffix: InkWell(
                      onTap: () {
                        Get.toNamed(kFilterScreenRoute);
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
                    onTap: () {
                      Get.toNamed(kCategoryProductSearchScreenRoute);
                    },
                  ),
                  SizedBox(height: getHeight(19)),
                  Column(
                    children: [
                      CarouselSlider(
                        items: [
                          _buildBanner("Welcome to Rentify",
                              "where your rental journey begins—easy,\nsecure, and reliable."),
                          _buildBanner("Tip",
                              "Always review item images and conditions\nfor a smooth rental experience."),
                        ],
                        options: CarouselOptions(
                          height: getHeight(100),
                          viewportFraction: 1.0,
                          onPageChanged: (index, reason) {
                            controller.currentBannerIndex.value = index;
                          },
                          autoPlay: true,
                        ),
                      ),
                      SizedBox(height: getHeight(16)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(2, (index) {
                          return _buildDot(index);
                        }),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(15)),
                  Obx(() {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: controller.categories.map((category) {
                          return GestureDetector(
                            onTap: () {
                              controller.selectedCategory.value = category.name;
                              controller.filterProducts();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(15),
                                  vertical: category.icon != ''
                                      ? getHeight(4)
                                      : getHeight(7.5)),
                              margin: EdgeInsets.only(right: getWidth(17)),
                              decoration: BoxDecoration(
                                  color: controller.selectedCategory.value ==
                                          category.name
                                      ? kPrimaryColor
                                      : kGreyShade11Color,
                                  borderRadius: BorderRadius.circular(29)),
                              child: Row(
                                children: [
                                  category.icon != ''
                                      ? Image.asset(
                                          category.icon,
                                          height: getHeight(18),
                                          width: getWidth(18),
                                          color: controller
                                                      .selectedCategory.value ==
                                                  category.name
                                              ? kWhiteColor
                                              : null,
                                        )
                                      : const SizedBox.shrink(),
                                  category.icon != ''
                                      ? SizedBox(width: getWidth(10))
                                      : const SizedBox.shrink(),
                                  Text(
                                    category.name,
                                    style: AppStyles.blackTextStyle().copyWith(
                                        fontSize: 14.sp,
                                        fontFamily: 'SFProDisplay',
                                        color:
                                            controller.selectedCategory.value ==
                                                    category.name
                                                ? kWhiteColor
                                                : kBlackShade3Color),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  }),
                  SizedBox(height: getHeight(16)),
                  Obx(() {
                    if (controller.isLoading.value) {
                      return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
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
                            isFav: controller.isLoggedIn.value,
                            isHome: true,
                          ),
                        );
                        //controller.filteredProducts[index]);
                      },
                    );
                  }),
                  // Align(
                  //   alignment: Alignment.centerRight,
                  //   child: InkWell(
                  //     onTap: () {
                  //       Get.toNamed(kChatDetailScreenRoute, arguments: {
                  //         'id': "admin",
                  //         'name': "Customer Support",
                  //         'imageUrl': "",
                  //       });
                  //     },
                  //     child: Image.asset(
                  //       kSwitchIcon,
                  //       height: getHeight(82),
                  //       width: getWidth(99),
                  //     ),
                  //   ),
                  // ),
                  SizedBox(height: getHeight(8)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBanner(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(16), vertical: getHeight(5)),
      decoration: BoxDecoration(
        color: kGreyShade8Color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title,
              style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                  fontFamily: 'ClashDisplay')),
          SizedBox(height: getHeight(10)),
          Text(subtitle,
              style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 14.sp,
                  fontFamily: 'SFProDisplay',
                  color: kGreyShade7Color)),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return Obx(() => Container(
          margin: EdgeInsets.symmetric(horizontal: getWidth(4)),
          height: getHeight(6),
          width: getWidth(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: controller.currentBannerIndex.value == index
                ? kPrimaryColor
                : kGreyShade14Color,
          ),
        ));
  }
}
