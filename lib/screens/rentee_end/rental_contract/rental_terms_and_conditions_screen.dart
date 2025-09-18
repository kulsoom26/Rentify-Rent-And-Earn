import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Terms and Conditions:",
          style: GoogleFonts.mulish(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: kBlackShadeColor),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: kBlackColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: kBgColor,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.only(
            left: getWidth(20), top: getHeight(27), right: getWidth(30)),
        child: ListView(
          children: [
            _buildTermItem(
              title: "Rental Period:",
              description:
                  "The rentee agrees to rent the item for the period specified above.",
            ),
            _buildTermItem(
              title: "Condition of the Item:",
              description:
                  "Both parties agree that the item is in the condition documented in the initial photos uploaded before pickup.",
            ),
            _buildTermItem(
              title: "Deposit:",
              description:
                  "The rentee understands that a deposit is required and will be held in escrow. The deposit will be refunded after the item is returned in the condition documented.",
            ),
            _buildTermItem(
              title: "Return Policy:",
              description:
                  "The rentee must return the item on the agreed-upon date. Any delay or damage may result in additional charges or forfeiture of the deposit.",
            ),
            _buildTermItem(
              title: "Verification:",
              description:
                  "The rentee’s ID (driver’s license or passport) must be shown at pickup to verify identity.",
            ),
            _buildTermItem(
              title: "Damages and Liability:",
              description:
                  "The rentee is responsible for any damages that occur while the item is in their possession.",
            ),
            _buildTermItem(
              title: "Disputes:",
              description:
                  "Any disputes will be handled through the app’s customer support and may be escalated if necessary.",
            ),
            _buildTermItem(
              title: "Acceptance:",
              description:
                  "By signing this contract, both parties agree to the terms and conditions outlined.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTermItem({required String title, required String description}) {
    return Padding(
      padding: EdgeInsets.only(bottom: getHeight(20)),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title ",
              style: AppStyles.greyTextStyle().copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  color: kPrimaryColor,
                  wordSpacing: 0.8),
            ),
            TextSpan(
              text: description,
              style: AppStyles.greyTextStyle().copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  color: kGreyShade24Color),
            ),
          ],
        ),
      ),
    );
  }
}
