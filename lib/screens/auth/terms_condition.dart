import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class EULAScreen extends StatelessWidget {
  const EULAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "END USER LICENSE AGREEMENT",
          style: GoogleFonts.mulish(
              fontSize: 17.sp,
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
      body:
          // Padding(
          // padding: EdgeInsets.only(
          //     left: getWidth(20), top: getHeight(27), right: getWidth(30)),
          //   child: ListView(
          //     children: [
          //       _buildTermItem(
          //         title: "Rental Period:",
          //         description:
          //             "The rentee agrees to rent the item for the period specified above.",
          //       ),
          //       _buildTermItem(
          //         title: "Condition of the Item:",
          //         description:
          //             "Both parties agree that the item is in the condition documented in the initial photos uploaded before pickup.",
          //       ),
          //       _buildTermItem(
          //         title: "Deposit:",
          //         description:
          //             "The rentee understands that a deposit is required and will be held in escrow. The deposit will be refunded after the item is returned in the condition documented.",
          //       ),
          //       _buildTermItem(
          //         title: "Return Policy:",
          //         description:
          //             "The rentee must return the item on the agreed-upon date. Any delay or damage may result in additional charges or forfeiture of the deposit.",
          //       ),
          //       _buildTermItem(
          //         title: "Verification:",
          //         description:
          //             "The rentee’s ID (driver’s license or passport) must be shown at pickup to verify identity.",
          //       ),
          //       _buildTermItem(
          //         title: "Damages and Liability:",
          //         description:
          //             "The rentee is responsible for any damages that occur while the item is in their possession.",
          //       ),
          //       _buildTermItem(
          //         title: "Disputes:",
          //         description:
          //             "Any disputes will be handled through the app’s customer support and may be escalated if necessary.",
          //       ),
          //       _buildTermItem(
          //         title: "Acceptance:",
          //         description:
          //             "By signing this contract, both parties agree to the terms and conditions outlined.",
          //       ),
          //     ],
          //   ),
          // ),
          Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Please read this End User License Agreement (\"Agreement\") carefully before using the Rentify mobile application.\nBy downloading or using the App, you agree to be bound by the terms and conditions of this Agreement.",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "1. License Grant",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    "The Rentify grants you a limited, non-exclusive, non-transferable, revocable license to use the App for listing, renting, and managing products in accordance with this Agreement.",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "2. User Accounts",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    "You must register for an account to access certain features of the App. You agree to provide accurate, current, and complete information and to update it as needed.",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "3. Product Listings and Rentals",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text('Users may list products for rent and earn income from other users ("Renters") who rent those products.', textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),),
                  SizedBox(
                    height: getHeight(2),
                  ),
                  Text(
                    "\u2022  A platform service fee may apply to transactions, deducted automatically.",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  Text(
                    "\u2022  Renters agree to pay the listed rental fee via Stripe, our integrated payment processor",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                 
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "4. Prohibited Content",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    "Users are prohibited from listing products or posting content that is false, misleading, illegal, or harmful. The Company reserves the right to remove any content and suspend or terminate accounts violating this policy",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "5. Reporting and Moderation",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'Users can report any misleading or inappropriate product listings or content. Reported items will be reviewed by our moderation team, and appropriate actions will be taken.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "6. Chat Feature",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'The App includes a built-in chat feature for users to communicate regarding product rentals. Users agree to use this feature responsibly. Any abusive, harassing, or inappropriate behavior may result in account suspension or termination.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "7. Payments",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'All payments are processed securely through Stripe. The Company is not responsible for payment issues that arise outside the Stripe platform.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "8. Intellectual Property",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'The App and its original content, features, and functionality are and will remain the exclusive property of the Company. This Agreement does not grant you ownership of any intellectual property rights in the App.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "9. Termination",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'This license is effective until terminated by either party. You may terminate this Agreement by deleting the App and all copies from your device. We may terminate your access if you violate this Agreement or applicable laws.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "10. Limitation of Liability",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'To the fullest extent permitted by applicable law, the Company shall not be liable for any indirect, incidental, special, or consequential damages arising out of or relating to your use of the App.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "11. Disclaimer of Warranties",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'The App is provided "as is" and "as available" without warranty of any kind. We do not guarantee that the App will be error-free or uninterrupted.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "12. Governing Law",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'This Agreement shall be governed by and construed in accordance with the laws of Canada, without regard to its conflict of law provisions.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "13. Amendments",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  Text(
                    'We reserve the right to modify this Agreement at any time. Continued use of the App after such changes constitutes your acceptance of the new terms.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    "14. Contact Information",
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: kPrimaryColor,
                        wordSpacing: 0.8),
                  ),
                  SizedBox(
                    height: getHeight(4),
                  ),
                  
                  Text(
                    'If you have any questions about these Terms, please contact us at:',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Text(
                    '\u2022  Email: contact@rentify.org',
                    textAlign: TextAlign.justify,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: kBlackShade2Color),
                  ),
                  
                  SizedBox(
                    height: getHeight(15),
                  ),
                ],
              ),
            ],
          ),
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
                  color: kBlackShade2Color),
            ),
          ],
        ),
      ),
    );
  }
}
