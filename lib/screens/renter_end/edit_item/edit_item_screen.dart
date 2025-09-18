import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/image_selection_dialog.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/renter_end/edit_item/controller/edit_item_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class EditItemScreen extends StatefulWidget {
  const EditItemScreen({super.key});

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  final EditItemController controller = Get.find();
  int _currentIndex = 0;

  String formatDates(List<DateTime> dates) {
    if (dates.isEmpty) return "Select Dates";
    return dates.map((date) => DateFormat('MMM dd').format(date)).join(", ");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "Edit Detail", textColor: kBlackColor),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(32)),
            Obx(() => CarouselSlider(
                  options: CarouselOptions(
                    height: getHeight(154),
                    viewportFraction: 0.8,
                    enableInfiniteScroll: controller.uploadImages.length > 1,
                    autoPlay: controller.uploadImages.length > 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                  items: controller.uploadImages.map((imageUrl) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: getWidth(260),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: imageUrl.startsWith('/')
                                  ? FileImage(File(imageUrl))
                                  : NetworkImage(imageUrl),
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                )),
            SizedBox(height: getHeight(12)),
            Obx(() => Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      controller.uploadImages.length,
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
                )),
            SizedBox(height: getHeight(30)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: getHeight(35),
                    child: TextField(
                      controller: controller.titleController,
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 18.sp, fontWeight: FontWeight.bold),
                      decoration:
                          const InputDecoration(border: InputBorder.none),
                    ),
                  ),
                  SizedBox(height: getHeight(8)),
                  SizedBox(
                    height: getHeight(25),
                    child: TextField(
                      controller: controller.rentalPriceController,
                      keyboardType: TextInputType.number,
                      style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration:
                          const InputDecoration(border: InputBorder.none),
                    ),
                  ),
                  SizedBox(height: getHeight(5)),
                  Text(
                    "[Rental price per day]",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp),
                  ),
                  TextField(
                    controller: controller.descController,
                    maxLines: null,
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                    decoration: const InputDecoration(border: InputBorder.none),
                  ),
                  Text(
                    "Category",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: getHeight(8)),
                  Container(
                    height: getHeight(50),
                    padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: kGreyShade1Color,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: kGreyShade2Color)),
                    child: Obx(
                      () {
                        return DropdownButton<CategoryModel>(
                          hint: Text("Select Category",
                              style: AppStyles.greyTextStyle()),
                          isExpanded: true,
                          underline: const SizedBox(),
                          value: controller.selectedCategory.value,
                          onChanged: (CategoryModel? selectedCategory) {
                            if (selectedCategory != null) {
                              controller.onCategorySelected(selectedCategory);
                            }
                          },
                          items: controller.categories
                              .map<DropdownMenuItem<CategoryModel>>(
                            (CategoryModel category) {
                              return DropdownMenuItem<CategoryModel>(
                                value: category,
                                child: Text(category.name,
                                    style: AppStyles.greyTextStyle()),
                              );
                            },
                          ).toList(),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: getHeight(10)),
                  Text('Location',
                      style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 16.sp,
                      )),
                  SizedBox(height: getHeight(8)),
                  CustomTextField(
                      height: 53,
                      controller: controller.locationController,
                      hintText: "Location",
                      readOnly: true,
                      suffix: const Icon(
                        Icons.location_pin,
                        color: kDarkGreyColor,
                      ),
                      onTap: () async {
                        Get.to(() => SelectLocationScreen())
                            ?.then((selectedLocation) {
                          if (selectedLocation != null) {
                            controller.locationController.text =
                                selectedLocation;
                          }
                        });
                      }),
                  SizedBox(height: getHeight(10)),
                  Text(
                    "Upload Photos",
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                  ),
                  Obx(() {
                    return controller.uploadImages.isEmpty
                        ? Container()
                        : SizedBox(
                            height: getHeight(112),
                            child: ListView.builder(
                              padding: EdgeInsets.only(top: getHeight(20)),
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.uploadImages.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                    padding:
                                        EdgeInsets.only(right: getWidth(10)),
                                    child: Stack(
                                      children: [
                                        controller.uploadImages[index]
                                                .startsWith('/')
                                            ? Image.file(
                                                File(controller
                                                    .uploadImages[index]),
                                                height: getHeight(112),
                                                width: getWidth(167),
                                                fit: BoxFit.cover,
                                              )
                                            : ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                child: Image.network(
                                                  controller
                                                      .uploadImages[index],
                                                  // height: getHeight(112),
                                                  // width: getWidth(167),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                        Positioned(
                                          top: getHeight(2),
                                          right: getWidth(2),
                                          child: InkWell(
                                            onTap: () {
                                              controller.removeImage(index);
                                            },
                                            child: CircleAvatar(
                                              radius: 10,
                                              child: Icon(
                                                Icons.close,
                                                size: 15.sp,
                                                color: kPurple1Color,
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ));
                              },
                            ),
                          );
                  }),
                  SizedBox(height: getHeight(20)),
                  InkWell(
                    onTap: () {
                      showImageSourceDialog(
                        context,
                        onTapCamera: () {
                          controller.pickCamera();
                          Get.back();
                        },
                        onTapGallery: () {
                          controller.changeImage();
                          Get.back();
                        },
                      );
                    },
                    child: Row(
                      children: [
                        Container(
                          height: getHeight(50),
                          width: getWidth(50),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: kGreyColor)),
                          child: Center(
                            child: Image.asset(
                              kUploadIcon,
                              height: getHeight(18),
                              width: getWidth(18),
                              color: kGreyColor,
                            ),
                          ),
                        ),
                        SizedBox(width: getWidth(16)),
                        Text('Upload Photo',
                            style: AppStyles.greyTextStyle().copyWith(
                              fontSize: 14.sp,
                            )),
                      ],
                    ),
                  ),
                  SizedBox(height: getHeight(38)),
                  Obx(
                    () => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : CustomButton(
                            title: 'Save',
                            onTap: () {
                              controller.save('${controller.product.id}',
                                  isHomePage: controller.isHomePage);
                            }),
                  ),
                  SizedBox(height: getHeight(20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
