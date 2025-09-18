import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/product_tile.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/favourite_controller.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class FavouriteProductsScreen extends StatefulWidget {
  const FavouriteProductsScreen({super.key});

  @override
  State<FavouriteProductsScreen> createState() =>
      _FavouriteProductsScreenState();
}

class _FavouriteProductsScreenState extends State<FavouriteProductsScreen> {
  final FavouriteController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getFavProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: "Favorite Items",
          onBackButtonTap: () {
            Get.back();
          }),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Obx(() {
          if (controller.isLoading.value) {
            return GridView.builder(
                padding: EdgeInsets.symmetric(vertical: getHeight(15)),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: getHeight(16),
                  crossAxisSpacing: getWidth(16),
                  mainAxisExtent: getHeight(210),
                ),
                itemCount: 6,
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
                    style: AppStyles.blackTextStyle()
                        .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: getHeight(10)),
                  IconButton(
                    onPressed: controller.getFavProducts,
                    icon: const Icon(Icons.replay_outlined),
                  ),
                ],
              ),
            );
          } else if (controller.favProducts.isEmpty) {
            return Center(
              child: Text(
                "No fav products",
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            );
          }

          return GridView.builder(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: getHeight(16),
                crossAxisSpacing: getWidth(16),
                mainAxisExtent: getHeight(215)),
            itemCount: controller.favProducts.length,
            itemBuilder: (context, index) {
              final product = controller.favProducts[index];

              return ProductTile(
                product: product,
                isFav: true,
              );
            },
          );
        }),
      ),
    );
  }
}
