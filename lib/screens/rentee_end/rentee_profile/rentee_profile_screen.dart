import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/controller/rentee_profile_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RenteeProfileScreen extends StatefulWidget {
  const RenteeProfileScreen({super.key});

  @override
  State<RenteeProfileScreen> createState() => _RenteeProfileScreenState();
}

class _RenteeProfileScreenState extends State<RenteeProfileScreen> {
  final RenteeProfileController controller = Get.find();

  final SessionManagement _sessionManagement = SessionManagement();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: 'Profile Page',
          onBackButtonTap: () {
            Get.back();
          }),
      body: Obx(() => controller.user.value == null
          ? const Center(
              child: CircularProgressIndicator(
                color: kPrimaryColor,
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: getHeight(14)),
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(18), vertical: getHeight(18)),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            gradient: const LinearGradient(
                              colors: [kPrimaryColor, kSecondaryColor],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: kBlackColor.withOpacity(0.05),
                                blurRadius: 4,
                                spreadRadius: 0,
                                offset: const Offset(0, 4),
                              )
                            ]),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage:
                                  controller.user.value!.profilePic == ""
                                      ? AssetImage(kDummy)
                                      : NetworkImage(
                                          controller.user.value!.profilePic),
                            ),
                            SizedBox(width: getWidth(10)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.user.value!.name,
                                  style: AppStyles.whiteTextStyle().copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '@${controller.user.value!.name}',
                                  style: AppStyles.whiteTextStyle().copyWith(
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: getHeight(22)),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: getWidth(16), vertical: getHeight(24)),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: kWhiteColor,
                          boxShadow: [
                            BoxShadow(
                              color: kPrimaryColor.withOpacity(0.05),
                              blurRadius: 3.2,
                              spreadRadius: 0,
                              offset: const Offset(0, 3),
                            )
                          ]),
                      child: Column(
                        children: [
                          _buildProfileOption(kUserIcon, 'My Account',
                              'Edit your personal accounts here', () {
                            Get.toNamed(kEditProfileScreenRoute);
                          }),
                          _buildProfileOption(kShopIcon, 'Renter Profile',
                              'Click here to switch to your rental profile.',
                              () {
                            controller.switchRole();
                          }),
                          _buildProfileOption(
                              kCustomerSupportIcon,
                              'Customer Support',
                              'Click here to send your request to CS.', () {
                           Get.toNamed(kCustomerSupportScreenRoute);
                          }),
                          _buildProfileOption(
                              kNotificationIcon,
                              'Give Feedback',
                              'And write something along, we appreciate your feedback.',
                              () {Get.toNamed(
                              kChatDetailScreenRoute,
                              arguments: {
                                'id': "admin",
                                'name': "Customer Support",
                                'imageUrl': "",
                              },
                            );}),
                             _buildProfileOption(kEarningFilledIcon, 'Wallet', '', () async{
                           Get.toNamed(kWalletScreenRoute);
                          }),
                             _buildProfileOption(kTermsIcon, 'Terms & Conditions', '', () async{
                           Get.toNamed(kTermsScreenRoute);
                          }),
                           _buildProfileOption(kPrivacycon, 'Privacy & Policies', '', () async{
                           Get.toNamed(kPrivacyScreenRoute);
                          }),
                           _buildProfileOption(kCookiesIcon, 'Cookies', '', () async{
                           Get.toNamed(kCookiesScreenRoute);
                          }),
                          _buildProfileOption(kLogoutIcon, 'Log out', '', () {
                            
                            _sessionManagement.removeSession(
                                token: SessionTokenKeys.kUserTokenKey);
                            _sessionManagement.removeSession(
                                token: SessionTokenKeys.kUserModelKey);
                            _sessionManagement.removeSession(
                                token: SessionTokenKeys.kUserDataKey);
                            _sessionManagement.removeSession(
                                token: SessionTokenKeys.kIsRememberMeKey);
                            Get.offAllNamed(kOnBoardingScreenRoute);
                          }),
                          _buildProfileOption(kDeactivateIcon, 'Delete Account', '', () async{
                           await controller.deleteAccount();
                          }),

                        ],
                      ),
                    ),
                    SizedBox(height: getHeight(30)),
                  ],
                ),
              ),
            )),
    );
  }

  Widget _buildProfileOption(
      String icon, String title, String subtitle, Function()? onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        height: getHeight(40),
        width: getWidth(40),
        decoration: BoxDecoration(
          color: kPrimaryColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Image.asset(
            icon,
            color: kPrimaryColor,
            height: getHeight(20),
            width: getWidth(20),
          ),
        ),
      ),
      title: Text(
        title,
        style: AppStyles.blackTextStyle().copyWith(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'SFProDisplay'),
      ),
      subtitle: subtitle.isNotEmpty
          ? Text(
              subtitle,
              style: AppStyles.greyTextStyle().copyWith(
                  fontSize: 14.sp,
                  fontFamily: 'SFProDisplay',
                  color: kBlackShadeColor.withOpacity(0.35)),
            )
          : null,
      trailing: const Icon(Icons.chevron_right, color: kGreyShade28Color),
      onTap: onTap,
    );
  }
}
