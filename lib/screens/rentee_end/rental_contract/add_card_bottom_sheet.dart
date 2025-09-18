import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/custom_widgets/input_formatters.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/controller/card_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AddCardBottomSheet extends StatelessWidget {
  final CardController controller = Get.find();

  AddCardBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(7), vertical: getHeight(30)),
        decoration: const BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add your payment information',
                    style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                          height: getHeight(18),
                          width: getWidth(18),
                          decoration: const BoxDecoration(
                            color: kPrimaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                              child: Icon(
                            Icons.close,
                            color: kWhiteColor,
                            size: 16.sp,
                          )))),
                ],
              ),
            ),
            SizedBox(height: getHeight(23)),
            Text('Card Information', style: AppStyles.blackTextStyle()),
            SizedBox(height: getHeight(12)),
            Stack(
              children: [
                CustomTextField(
                  height: 60,
                  controller: controller.cardNumberController,
                  hintText: 'Card Number',
                  hintColor: kGreyShade20Color,
                  textInputType: TextInputType.number,
                  fillColor: kWhiteColor,
                  borderColor: kGreyShade8Color,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    CardNumberInputFormatter(),
                  ],
                ),
                Positioned(
                  right: getWidth(20),
                  top: getHeight(22),
                  bottom: getHeight(22),
                  child: Stack(
                    children: [
                      SizedBox(width: getWidth(86)),
                      Container(
                        height: getHeight(16),
                        width: getWidth(23),
                        decoration: BoxDecoration(
                          color: kBlueColor,
                          border: Border.all(color: kGreyShade14Color),
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                        child: Center(
                          child: Image.asset(
                            kAmexIcon,
                            height: getHeight(5),
                            width: getWidth(19),
                          ),
                        ),
                      ),
                      Positioned(
                        left: getWidth(21),
                        child: Container(
                          height: getHeight(16),
                          width: getWidth(23),
                          decoration: BoxDecoration(
                            border: Border.all(color: kGreyShade14Color),
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                          child: Center(
                            child: Image.asset(
                              kMasterCardIcon,
                              height: getHeight(10),
                              width: getWidth(15),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: getWidth(21),
                        child: Container(
                          height: getHeight(16),
                          width: getWidth(23),
                          decoration: BoxDecoration(
                            border: Border.all(color: kGreyShade14Color),
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                          child: Center(
                            child: Image.asset(
                              kUnionPayIcon,
                              height: getHeight(10),
                              width: getWidth(16),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: getWidth(0),
                        child: Container(
                          height: getHeight(16),
                          width: getWidth(23),
                          decoration: BoxDecoration(
                            border: Border.all(color: kGreyShade14Color),
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                          child: Center(
                            child: Image.asset(
                              kVisaIcon,
                              height: getHeight(6),
                              width: getWidth(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: getHeight(24)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomTextField(
                  width: 170,
                  height: 60,
                  controller: controller.expiryDateController,
                  hintText: 'MM/YY',
                  textInputType: TextInputType.number,
                  hintColor: kGreyShade20Color,
                  fillColor: kWhiteColor,
                  borderColor: kGreyShade8Color,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    ExpiryDateInputFormatter(),
                  ],
                ),
                CustomTextField(
                  width: 170,
                  height: 60,
                  controller: controller.cvvController,
                  hintText: 'CVC',
                  textInputType: TextInputType.number,
                  hintColor: kGreyShade20Color,
                  fillColor: kWhiteColor,
                  borderColor: kGreyShade8Color,
                ),
              ],
            ),
            SizedBox(height: getHeight(12)),
            Text('Billing Address', style: AppStyles.blackTextStyle()),
            SizedBox(height: getHeight(12)),
            CustomTextField(
              height: 60,
              controller: controller.countryController,
              hintText: 'Country / Region',
              hintColor: kGreyShade20Color,
              fillColor: kWhiteColor,
              borderColor: kGreyShade8Color,
            ),
            SizedBox(height: getHeight(12)),
            CustomTextField(
              height: 60,
              controller: controller.zipCodeController,
              hintText: 'ZIP Code',
              textInputType: TextInputType.number,
              hintColor: kGreyShade20Color,
              fillColor: kWhiteColor,
              borderColor: kGreyShade8Color,
            ),
            SizedBox(height: getHeight(22)),
            Center(
              child: CustomButton(
                title: 'Rent | \$162.99',
                colors: const [kPrimaryColor, kPrimaryColor],
                onTap: () {
                  controller.addCard();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}


