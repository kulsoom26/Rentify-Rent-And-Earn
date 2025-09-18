import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/controller/rentee_profile_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CookiesScreen extends GetView<RenteeProfileController> {
  const CookiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: "Cookies",
          
          textColor: kBlackColor,
          onBackButtonTap: () {
            Get.back();
          }
          
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(5),
                ),
                Center(
                  child: Text('Welcome to Rentify!',
                      style: AppStyles.darkGreyTextStyle()
                          .copyWith(fontSize: 17.sp,)),
                ),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify is owned and operated by 2671721 Alberta LTD. This cookie policy explains how and why cookies and other similar technologies may be stored on and accessed from your device when you use or visit:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(5),
                ),
                Text('\u2022 https://rentifyworld.com',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(5),
                ),
                Text('In this cookie policy, the words “website” refer to the Rentify website, “we”, “us”, “our”, and “Rentify” refer to 2671721 Alberta LTD, and “you” and “user” refer to you, the user and visitor of the Rentify website. This cookie policy should be read together with our privacy policy and our terms and conditions. By using the website, you accept the use of cookies by Rentify, in the terms contained in this policy.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('1. GENERAL INFORMATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The information collected through cookies will be under responsibility and in charge of:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  2671721 Alberta LTD. - Rentify.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  (Insert contact information, email, phone, etc.)',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('2. WHAT ARE COOKIES?',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Cookies are small text files placed on your computer or mobile device when you visit a website. These files enable the website to recognize your device and recall whether you have visited the site before. Cookies are a common technology on the web and have been used by most websites for many years. They play a crucial role in making websites function more effectively. Cookies help track which sections of the website users interact with and allow for a personalized browsing experience. Additionally, cookies provide valuable data that helps us monitor and enhance the website’s performance.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('3. CONSENT',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Along with this document, when you visit our website for the first time, you will be shown a notice or banner on the home page of the website, informing you about the use of cookies by our website, where you can accept or reject the use of cookies by the website. By clicking ‘Accept’ in this notice, you are giving your explicit consent to our use of cookies on your device. These cookies are used to enhance your browsing experience, personalize content, analyze site traffic and enable specific functionality related to our online operations. Your consent allows us to provide you with a more personalized and efficient user experience. If you decide to withdraw your consent at any time, you can do so by adjusting your browser\'s cookie settings. However, please note that refusing to use cookies or disabling certain cookies may reduce the functionality of the site and negatively impact your overall experience.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('4. LEGAL BASIS AND LEGITIMATE INTERESTS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('On our website, we use cookies based on our legitimate interests to provide the best possible user experience and to continuously enhance our site. These interests include optimizing our online services, personalizing content and advertising, and ensuring the security and efficiency of our website. Cookies enable us to gain insights into how users interact with our website, allowing us to tailor and improve our services and functionalities to better meet their needs and preferences. Although we believe that our legitimate interests in using cookies do not outweigh your fundamental rights and freedoms, you still have the choice to refuse or manage the use of cookies through your browser settings or by using the tools available on our website.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('5. WITHDRAWAL AND OBJECTION (OPT-OUT)',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('By accessing our website, you agree to the use of cookies that enhance the browsing experience and allow the personalization of content and advertisements. However, we understand and respect your right to privacy. If you wish to opt-out or exercise your choice to not participate (Opt-Out), you can set your browser to refuse all cookies or to indicate when a cookie is being sent. Please note that some features of the site may not function properly without the use of cookies. In addition, we provide links or tools on our site that allow you to specifically decline the use of certain cookies.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('6. STORAGE DURATION OF COOKIES',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The cookies used on our website have different retention periods depending on their purpose. Necessary cookies, which are essential for the basic operation of the site, are stored only for the time necessary to provide the services requested, such as secure access to restricted areas or user authentication. These cookies cannot be disabled, as without them the website would not function properly. Functionality cookies, which allow us to remember your preferences, such as language or personalized site settings, may have a variable duration. Some of these cookies may be session cookies, meaning that they are deleted when you close your browser, while others may be stored for longer periods, up to several years, to provide a smooth and consistent user experience on repeat visits. Analytical cookies allow us to track activity on the website to improve its performance and the user experience. These cookies are kept for a maximum of 24 months before being automatically deleted. You can manage or delete these cookies at any time through your browser settings. However, by disabling or deleting these cookies, some functionality of the site may be limited, which could affect your browsing experience. In addition, there are cookies that can be classified in the ‘other’ category, which include those that do not fit directly into the above categories but are used for other specific purposes, such as improving security or analyzing the more detailed use of the website. These cookies have different durations and, like analytics cookies, can be managed or deleted at the user\'s discretion through browser settings. Please note that deleting or rejecting cookies may adversely affect the functionality of the site and may limit some features, impacting the overall experience when interacting with our website.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('7. COOKIE SETTINGS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('If you do not want cookies to be dropped on your device, you can adjust the setting of your Internet browser to reject the setting of all or some cookies and to alert you when a cookie is placed on your device. For further information about how to do so, please refer to your browser ‘help’, ‘tool’, or ‘edit’ section. Please note that if you use your browser settings to block all cookies, including strictly necessary cookies, you may not be able to access or use all or parts of the functionalities of Rentify. If you want to remove previously-stored cookies, you can manually delete the cookies at any time. However, this will not prevent Rentify from placing further cookies on your device unless and until you adjust your Internet browser setting as described above. We provide the links for the management and blocking of cookies depending on the browser you use:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  Microsoft Edge: https://support.microsoft.com/en-us/office/delete-cookies-in-microsoft-edge-63947406-40ac-c3b8-57b9-2a946a29ae09?ui=en-us&rs=en-us&ad=us',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  Firefox: https://support.mozilla.org/en-US/kb/clear-cookies-and-site-data-firefox',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  Chrome: https://support.google.com/chrome/answer/95647?hl=en',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  Safari: https://support.apple.com/guide/safari/manage-cookies-and-website-data-sfri11471/mac',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  Opera: https://help.opera.com/en/latest/web-preferences/',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('In cases where you access the website through an iOS or Android mobile device, please follow the instructions below to delete or block cookies on your device:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  Android: https://support.google.com/answer/32050',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('\u2022  iOS: https://support.apple.com/en-us/HT201265',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),

                SizedBox(
                  height: getHeight(15),
                ),
                Text('8. COOKIES WE USE',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('We use the following cookies on our website:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),SizedBox(
                  height: getHeight(5),
                ),
                 Table(
                      border: TableBorder.all(color: kBlackColor, width: 1),
                      columnWidths: const <int, TableColumnWidth>{
                        0: FractionColumnWidth(0.2),
                        1: FractionColumnWidth(0.2),
                        2: FractionColumnWidth(0.3),
                        3: FractionColumnWidth(0.2),
                        4:FractionColumnWidth(0.2)
                      },
                      defaultVerticalAlignment:
                          TableCellVerticalAlignment.middle,
                      children: [
                        TableRow(
                          children: [
                            _buildTableCell("Cookie", isHeader: true),
                            _buildTableCell("Domain", isHeader: true),
                            _buildTableCell("Description", isHeader: true),
                            _buildTableCell("Duration", isHeader: true),
                            _buildTableCell("Type", isHeader: true),
                          ],
                        ),
                        _buildTableRow(
                            "__cf_bm",
                            ".pexels.com",
                            "This cookie, set by Cloudflare, is used to support Cloudflare Bot Management.","1 hour", "Necessary"),
                        _buildTableRow(
                            "_cfuvid",
                            ".pexels.com",
                            "Calendly sets this cookie to track users across sessions to optimize user experience by maintaining session consistency and providing personalized services","Session", "Necessary"),
                        
                      ],
                    ),
                    SizedBox(
                  height: getHeight(15),
                ),
                    Text('9. PURPOSES OF OUR COOKIES',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Our cookies are used for the following purposes:\nNecessary: Necessary cookies are essential files that enable basic functions on the website, such as navigation and security. They do not collect personal information.\nFunctional: We use functional cookies to enhance your online experience by remembering user preferences and settings and maintaining consistency across the website, without tracking activities.\nAnalytics: These cookies help us understand how visitors use our website, by collecting information showing which are the most visited pages and other data regarding an analytical flow. We use this information to create a better experience for all users in our website.\nOther: Cookies in the ‘other’ category include those that do not specifically fit into the necessary, functional or analytical categories. These cookies can fulfil various functions, such as improving the security of the site or providing advanced analysis of the use of the website.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),SizedBox(
                  height: getHeight(15),
                ),
                 Text('10. CONTACT US',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('If you have questions or concerns about this cookie policy and the handling and security of your data, please contact us using the contact information below:\nRentify.\n(Insert contact information, email, phone, etc.)',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),SizedBox(
                  height: getHeight(15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
   TableRow _buildTableRow(String cookie, String domain, String description, String duration, String type) {
    return TableRow(
      children: [
        _buildTableCell(cookie),
        _buildTableCell(domain),
        _buildTableCell(description),
        _buildTableCell(duration),
        _buildTableCell(type),
      ],
    );
  }

  Widget _buildTableCell(String content, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(content,
          style: AppStyles.darkGreyTextStyle().copyWith(

              fontSize: isHeader ? 14.sp : 13.sp,
              fontWeight: isHeader ? FontWeight.w800 : FontWeight.normal)),
    );
  }
}