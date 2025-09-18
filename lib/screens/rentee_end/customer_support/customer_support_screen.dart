import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/screens/rentee_end/customer_support/controller/customer_support_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomerSupportScreen extends StatefulWidget {
  const CustomerSupportScreen({super.key});

  @override
  State<CustomerSupportScreen> createState() => _CustomerSupportScreenState();
}

class _CustomerSupportScreenState extends State<CustomerSupportScreen> {
  final CustomerSupportController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: "Customer Support", textColor: kBlackColor),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(24)),
              Text(
                "Title",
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
                      elevation: 0,
                      hint: Text("Select title",
                          style: AppStyles.greyTextStyle()),
                      isExpanded: true,
                      underline: const SizedBox(),
                      value: controller.titles.isNotEmpty
                          ? controller.selectedTitle.value ??
                              controller.titles.first
                          : null,
                      onChanged: (String? value) {
                        if (value != null) {
                          controller.onTitleSelected(value);
                        }
                      },
                      items: controller.titles.map<DropdownMenuItem<String>>(
                        (String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child:
                                Text(value, style: AppStyles.greyTextStyle()),
                          );
                        },
                      ).toList(),
                    );
                  },
                ),
              ),
              SizedBox(height: getHeight(12)),
              Text(
                "Description",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(8)),
              CustomTextField(
                height: 141,
                maxLines: 4,
                controller: controller.descController,
                hintText: "Description",
              ),
              SizedBox(height: getHeight(12)),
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
                                      borderRadius: BorderRadius.circular(6),
                                      child: Image.network(
                                        controller.uploadImages[index],
                                        // height: getHeight(112),
                                        // width: getWidth(167),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      top: getHeight(8),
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
                onTap: controller.changeImage,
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
              SizedBox(height: getHeight(97)),
              Obx(
                () => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : CustomButton(
                        title: 'Submit',
                        onTap: () {
                          controller.submit();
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
