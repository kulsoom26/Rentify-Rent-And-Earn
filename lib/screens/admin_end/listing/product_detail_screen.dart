
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/product_model.dart';
import 'package:rental_app/screens/admin_end/listing/controller/listing_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ProductDetailModel product = Get.arguments as ProductDetailModel;
  int _currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Detail", textColor: kBlackColor, fontFamily: 'ClashDisplay'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(32)),
            product.images.isNotEmpty ? CarouselSlider(
              options: CarouselOptions(
                height: getHeight(154),
                viewportFraction: 0.8,
                enableInfiniteScroll: product.images.length > 1,
                autoPlay: product.images.length > 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
              items: product.images.map((imageUrl) {
                return Builder(
                  builder: (BuildContext context) {
                    return SizedBox(
                      width: getWidth(260),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Center(
                            child: CircularProgressIndicator(),
                          ),
                          errorWidget: (context, url, error) => const Center(
                            child: Icon(Icons.image,size: 70, color: Colors.grey),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            )
                : SizedBox(
              height: getHeight(172),
                  child: Center(child: Text(
                  "No Images Found",
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                                ),),
                ),
            SizedBox(height: getHeight(12)),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  product.images.length,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: getWidth(4)),
                    width: getWidth(6),
                    height: getHeight(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index
                          ? kPrimaryColor
                          : kGreyShade14Color,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: getHeight(30)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: AppStyles.blackTextStyle()
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: getHeight(10)),
                  Row(
                    children: [
                      Text(
                        "\$${product.priceTotal.toStringAsFixed(0)} ",
                        style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "(\$${product.priceDeposit.toStringAsFixed(0)} Deposit Amount)",
                        style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(10)),
                  Text(
                    product.description,
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                  ),
                  SizedBox(height: getHeight(24)),
                  Text(
                    "Category",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Category",
                    controller: TextEditingController(text: product.category),
                    readOnly: true,
                    suffix: const Icon(
                      Icons.arrow_drop_down,
                      color: kDarkGreyColor,
                    ),
                  ),
                  SizedBox(height: getHeight(12)),
                  // Text(
                  //   "Availability",
                  //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  // ),
                  // SizedBox(height: getHeight(8)),
                  // CustomTextField(
                  //   hintText: "Set Dates",
                  //   controller: TextEditingController(
                  //       text: product.bookedDates.join(", ") ?? "Set Dates"),
                  //   readOnly: true,
                  //   suffix: const Icon(
                  //     Icons.calendar_month,
                  //     color: kDarkGreyColor,
                  //   ),
                  // ),
                  SizedBox(height: getHeight(12)),
                  Text(
                    "Location",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                    hintText: "Location",
                    controller: TextEditingController(
                        text: product.location),
                    readOnly: true,
                    suffix: const Icon(
                      Icons.location_pin,
                      color: kDarkGreyColor,
                    ),
                  ),
                  SizedBox(height: getHeight(20)),
                  product.status == "pending" ? Center(
                    child: CustomButton(
                      height: 50,
                      width: 164,
                      title: "Approve",
                      onTap: () {
                        final ListingController controller = Get.find();
                        controller.approveProduct(product.id,product,'approved');
                        Get.back(result: "approved");
                      },
                    )
                  ) :
                  const SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
