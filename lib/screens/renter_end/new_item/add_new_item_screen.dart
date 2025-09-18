
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/image_selection_dialog.dart';
import 'package:rental_app/models/category_model.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/renter_end/new_item/controller/add_new_item_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AddNewItemScreen extends StatefulWidget {
  const AddNewItemScreen({super.key});

  @override
  State<AddNewItemScreen> createState() => _AddNewItemScreenState();
}

class _AddNewItemScreenState extends State<AddNewItemScreen> {
  final AddNewItemController controller = Get.find();

  String formatDates(List<DateTime> dates) {
    if (dates.isEmpty) return "Select Dates";
    return dates.map((date) => DateFormat('MMM dd').format(date)).join(", ");
  }
  @override
  void initState() {
    super.initState();
    
    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      controller.setItemData(Get.arguments);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "ADD-ITEM", textColor: kBlackColor),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(25)),
              Text(
                "Title",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                hintText: "Title",
                controller: controller.titleController,
              ),
              SizedBox(height: getHeight(10)),
              Text(
                "Description",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                hintText: "Description",
                controller: controller.descController,
              ),
              SizedBox(height: getHeight(10)),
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
                      value: controller.categories.isNotEmpty
                          ? controller.selectedCategory.value ??
                              controller.categories.first
                          : null,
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
              Text(
                "Display phone number in listing?",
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
                    return DropdownButton<String>(
                      hint: Text("Select Yes or No",
                          style: AppStyles.greyTextStyle()),
                      isExpanded: true,
                      underline: const SizedBox(),
                      value: controller.selectedOption.value,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          controller.onSelectionChanged(newValue);
                        }
                      },
                      items: ['Yes', 'No']
                          .map<DropdownMenuItem<String>>((String option) {
                        return DropdownMenuItem<String>(
                          value: option,
                          child: Text(option, style: AppStyles.greyTextStyle()),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
              SizedBox(height: getHeight(10)),
              Text(
                "Rental Price",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                hintText: "Enter price",
                controller: controller.rentalPriceController,
                textInputType: TextInputType.number,
                suffixText: Text(
                  '\$\$\$',
                  style: AppStyles.darkGreyTextStyle(),
                ),
              ),
              // SizedBox(height: getHeight(5)),
              Text(
                "[per day]",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp),
              ),
              // SizedBox(height: getHeight(10)),
              // Text(
              //   "Market value of item",
              //   style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              // ),
              // SizedBox(height: getHeight(8)),
              // CustomTextField(
              //   hintText: "Enter price",
              //   onChanged: (value) {
              //     // int? marketValue = int.tryParse(
              //     //     controller.marketValuePriceController.text.trim());
              //     // controller.depositPriceController.text = marketValue != null
              //     //     ? (marketValue * 0.08).toString()
              //     //     : '';
              //   },
              //   controller: controller.marketValuePriceController,
              //   textInputType: TextInputType.number,
              //   suffixText: Text(
              //     '\$\$\$',
              //     style: AppStyles.darkGreyTextStyle(),
              //   ),
              // ),
              SizedBox(height: getHeight(10)),
              Text(
                "Deposit Price",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                hintText: "Enter price",
                controller: controller.depositPriceController,
                textInputType: TextInputType.number,
                readOnly: false,
                suffixText: Text(
                  '\$\$\$',
                  style: AppStyles.darkGreyTextStyle(),
                ),
              ),
              // SizedBox(height: getHeight(5)),
              Text(
                "[Note: The deposit price varies for each rentee and is not fixed.]",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp),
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
                        controller.locationController.text = selectedLocation;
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
                                padding: EdgeInsets.only(right: getWidth(10)),
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: Image.network(
                                        controller.uploadImages[index],
                                        // height: getHeight(112),
                                        // width: getWidth(167),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      top: getHeight(5),
                                      right: getWidth(5),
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
              SizedBox(height: getHeight(17)),
              Obx(
              ()=> controller.isLoading.value ? const Center(child: CircularProgressIndicator()):CustomButton(
                  title: 'Save Listing',
                  onTap: () {
                    controller.addProduct();
                  }),
              ),
              
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }
}
