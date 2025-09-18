import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/card_model.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/add_card_bottom_sheet.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/controller/card_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PaymentBottomSheet extends StatelessWidget {
  final CardController controller = Get.find();

  PaymentBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(7), vertical: getHeight(30)),
      decoration: const BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Add your payment information',
                  style: GoogleFonts.workSans(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: kPrimaryColor,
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
          Obx(() {
            if (controller.cards.isEmpty) {
              return const Text('No cards available. Add a card below.');
            }

            return ListView.builder(
              shrinkWrap: true,
              itemCount: controller.cards.length,
              itemBuilder: (context, index) {
                final card = controller.cards[index];
                return Obx(() => GestureDetector(
                      onTap: () {
                        controller.selectedCardIndex.value = index;
                      },
                      child: CardItem(
                          card: card,
                          isSelected:
                              controller.selectedCardIndex.value == index),
                    ));
              },
            );
          }),
          SizedBox(height: getHeight(15)),
          InkWell(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => AddCardBottomSheet(),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(kPlusCircleIcon,
                    height: getHeight(24), width: getWidth(24)),
                SizedBox(width: getWidth(11)),
                Text(
                  'Add',
                  style: GoogleFonts.robotoFlex(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: kGreyShade25Color,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: getHeight(26)),
          CustomButton(
            title: 'Pay | \$162.99',
            colors: const [kPrimaryColor, kPrimaryColor],
            onTap: () {
              if (controller.selectedCardIndex.value >= 0) {
                Get.offAllNamed(kPaymentSuccessScreenRoute);
              } else {
                showCustomSnackbar('Error', 'Please select a card');
              }
            },
          )
        ],
      ),
    );
  }
}

class CardItem extends StatelessWidget {
  final CardModel card;
  final bool isSelected;

  const CardItem({super.key, required this.card, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: getHeight(10)),
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(17), vertical: getHeight(10)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border:
            Border.all(color: isSelected ? kPrimaryColor : kGreyShade18Color),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Image.asset(
                card.cardTypeIcon,
                height: getHeight(28),
                width: getWidth(45),
              ),
              Text(
                card.cardType,
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: kBlackColor),
              ),
            ],
          ),
          SizedBox(width: getWidth(13)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '**** **** **** ${card.cardNumber.substring(11, 15)}',
                style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: kGreyShade25Color),
              ),
              Text(
                'Expires: ${card.expiryDate}',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 14.sp, color: kGreyShade26Color),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
