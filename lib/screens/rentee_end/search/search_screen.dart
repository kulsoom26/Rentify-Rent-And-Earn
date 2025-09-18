import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/rentee_end/search/controller/search_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SearchScreen extends StatelessWidget {
  final SearchScreenController controller = Get.put(SearchScreenController());

  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "Search", textColor: kBlackColor),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(26)),
              CustomTextField(
                controller: TextEditingController(),
                fillColor: kGreyShade8Color,
                borderColor: kGreyShade8Color,
                hintColor: kGreyShade7Color,
                hintText: "Search saved properties",
                prefix: Icon(
                  Icons.search,
                  color: kGreyShade7Color.withOpacity(0.7),
                ),
                onChanged: (value) {
                  if (value.isEmpty) {
                    controller.resetSearchResults();
                  } else {
                    controller.searchProperties(value);
                  }
                },
              ),
              SizedBox(height: getHeight(24)),
              Obx(() {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Last Search",
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'ClashDisplay'),
                    ),
                    SizedBox(height: getHeight(12)),
                    Wrap(
                      spacing: getWidth(15),
                      runSpacing: getHeight(10),
                      children: controller.filteredLastSearched
                          .map((search) => InkWell(
                                onTap: () {
                                  Get.toNamed(kCategoryProductSearchScreenRoute,
                                      arguments: search);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: kGreyShade8Color,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: getWidth(15),
                                    vertical: getHeight(11),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        search,
                                        style: AppStyles.blackTextStyle()
                                            .copyWith(fontSize: 14.sp),
                                      ),
                                      SizedBox(width: getWidth(8)),
                                      GestureDetector(
                                        onTap: () {
                                          controller.lastSearched
                                              .remove(search);
                                        },
                                        child: Container(
                                          height: getHeight(15),
                                          width: getWidth(15),
                                          decoration: const BoxDecoration(
                                              color: kBlackColor,
                                              shape: BoxShape.circle),
                                          child: Icon(
                                            Icons.close,
                                            color: kWhiteColor,
                                            size: 15.sp,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                    SizedBox(height: getHeight(24)),
                    Text(
                      "Popular Search",
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'ClashDisplay'),
                    ),
                    SizedBox(height: getHeight(12)),
                    Obx(() {
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:
                            controller.filteredPopularSearches.take(2).length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: getWidth(16),
                            mainAxisSpacing: getHeight(16),
                            mainAxisExtent: getHeight(239)),
                        itemBuilder: (context, index) {
                          final popularSearch =
                              controller.filteredPopularSearches[index];
                          return InkWell(
                            onTap: () {
                              Get.toNamed(kCategoryProductSearchScreenRoute,
                                  arguments: popularSearch['title']);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: kGreyShade8Color,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(22)),
                                    child: Image.asset(
                                      popularSearch['image'],
                                      fit: BoxFit.cover,
                                      height: getHeight(180),
                                      width: double.infinity,
                                    ),
                                  ),
                                  SizedBox(height: getHeight(15)),
                                  Center(
                                    child: Text(
                                      popularSearch['title'],
                                      style: AppStyles.blackTextStyle()
                                          .copyWith(
                                              fontSize: 18.sp,
                                              fontFamily: 'SFProDisplay',
                                              color: kBlackColor),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ],
                );
              }),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }
}
