import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/controller/rentee_profile_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PrivacyPolicyScreen extends GetView<RenteeProfileController> {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: customAppbar(
        title: "Privacy & Policy",
          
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
                Text('Rentify is owned and operated by 2671721 Alberta LTD. Rentify values your privacy and the protection of your personal data. This privacy policy describes what information we collect from you, how we collect it, how we use it, how we obtain your consent, how long we keep it in our databases and, if necessary, with whom we share it.\nBy using the platform and services, you are accepting the practices described in this privacy policy. Your use of the platform is also subject to our terms and conditions. In this privacy policy, refer to the Rentify mobile application and the Rentify website together, "we", "us", "our", and "Rentify" refers to 2671721 Alberta LTD, and "you" and "user", refers to you, the Rentify user. \nThis privacy policy may change from time to time. Your continued use of the platform and services after we make changes to this privacy policy will be deemed acceptance of those changes, so please check this policy periodically for updates. \nThis privacy policy has been developed and is maintained in accordance with all applicable national and international privacy and data protection laws and regulations and specifically, the Personal Information Protection and Electronic Documents Act (PIPEDA).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('1. HOW WE OBTAIN YOUR CONSENT',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('By using the Rentify platform, consisting of the website and the mobile application, users give their express and informed consent for the collection, use, processing and storage of their personal information under the terms described in this privacy policy. This consent is given freely and voluntarily in accordance with the Personal Information Protection and Electronic Documents Act (PIPEDA) and other applicable regulations in Canada. Users acknowledge and accept that Rentify collects, processes and stores their personal data for the purpose of offering, managing and improving the services of the platform. By carrying out any of the following activities, users give their consent for the processing of their personal information:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Visiting and browsing the Rentify website.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Downloading and installing the Rentify mobile application.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                   Text('\u2022  Using the functionalities of the platform in general.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Register and create an account on the platform, either through an email address or through third-party authentication providers such as Google.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Publish one or more items for rent on the platform (Renter).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Rent an item through the platform (Rentee).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Create and sign a rental agreement through the platform (Renter and Rentee).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Make the payment of the rental amount and the security deposit required by the Renter.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Communicate with other users through the platform\'s internal messaging system.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Provide a review once a rental is complete (Renter and Rentee).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                         Text('\u2022  Contact the Rentify team using the contact details and the contact form available on the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(5),
                ),
                Text('In compliance with PIPEDA, users have the right to withdraw their consent at any time, subject to legal or contractual restrictions. However, withdrawal of consent may limit access to certain functionalities of the platform and affect the provision of services offered by Rentify. Likewise, Rentify assures that the processing of users‘ personal data will be carried out with appropriate security measures to prevent unauthorised access, loss, alteration or improper disclosure. For more information on how Rentify handles personal information and users’ rights under Canadian data protection regulations, please refer to the full privacy policy.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('2. TYPES OF DATA COLLECTED',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify collects and processes different types of personal data from users when they access and use the platform, either through the website or the mobile application. The data collected may include information provided directly by users, information generated during interaction with the platform, and data collected automatically. The categories of data that Rentify may collect are described below:\n2.1. Personal Data: Rentify may collect personal information that users provide when registering, interacting with the platform or using its services, including, but not limited to:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Full name',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Email',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Telephone number',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022   Date of birth',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Residence address',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.2. Identity and Verification Documents: In order to guarantee security and prevent fraud, Rentify requests identity documents to verify the personal information and identity of users. This may include:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Driver\'s licence.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Passport',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  National identity document (DNI).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Other official government-issued identification.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('In addition, at the time of collection of the item, the Renter will physically verify the identity document of the Rentee and compare it with the information registered on the platform before proceeding with the rental. In case of disputes, fraud or security-related incidents, Rentify may share these documents with the competent authorities when required.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                   SizedBox(
                  height: getHeight(10),
                ),
                Text('2.3. Registration Data and User Account: When users create an account on Rentify, the platform collects the following information:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Authentication data and login credentials.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Profile photo (optional).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Linked account information (if you sign up through Google or another third-party authentication service).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022   Account preferences and settings.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.4. Payment Data: To process transactions and guarantee the security of rentals, Rentify collects financial information, which may include:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Payment card details (through external payment processors).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Billing information.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Amount of payments made.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Transaction history.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Security deposits provided when renting items..',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.5. User Content: Rentify may collect and store content that users generate and share within the platform, such as:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Images and photographs of items for rent.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Photographs of the condition of the item at the beginning and end of the rental.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Messages sent through the Rentify messaging system.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Reviews and ratings provided to other users.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Electronic signatures on rental agreements within the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.6. Usage Data: Rentify collects information about how users interact with the platform, which may include:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Browsing history within the website or mobile application.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Functionalities used and activity time on the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Listings visited, booked or created.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Frequency of use of the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Communications and requests made within the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.7. Automatically Collected Data: When users access the website or use the mobile application, Rentify may automatically collect certain technical information, including:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  IP address and internet service provider (ISP).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Browser type and version.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Type of device and operating system used.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Screen resolution and language settings.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Referrer URLs and pages visited before or after using the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                        SizedBox(
                  height: getHeight(10),
                ),
                Text('2.8. Analytical Data: Rentify uses analytical tools to improve the functionality and performance of the platform. This may include:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Performance metrics and load times.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Logs of platform errors and crashes.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Anonymised data on browsing patterns and user behaviour.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.9. Contact Data: Rentify collects contact information when users communicate with the platform, whether for support, queries or disputes, which may include:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Name and contact details provided in contact forms.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  History of conversations with the customer service team.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Information related to disputes or complaints.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('2.10. Geolocation Data: In order to improve the user experience and facilitate the process of renting items between people who are close to each other, Rentify may collect geolocation data, such as:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Precise or approximate location of the user based on the settings of their mobile device.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Address provided by the user in their account or in a transaction.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Location from which the platform is accessed.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('3. HOW LONG WE KEEP YOUR DATA',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The personal data provided by users through the platform will be kept for the time necessary to fulfill the legitimate purposes described in section 5 of this policy and/or until the user stops using the platform, closes the user account, uninstalls the application or requests the deletion of their data. Rentify may retain personal data for a longer period provided that the user has given consent to such processing, as long as such consent is not withdrawn. In addition, Rentify may be obliged to retain personal data for a longer period if required to do so in order to comply with a legal obligation or by order of an authority. Once the retention period has expired, the personal data will be deleted. Therefore, the right of access, the right of deletion, the right of rectification and the right of data portability cannot be asserted after the retention period has expired.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('4. PURPOSES OF DATA COLLECTION (LEGITIMATE PURPOSES)',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify collects and processes user data in order to provide, improve and ensure the proper functioning of the platform, as well as to guarantee the security of transactions and trust between users. The specific purposes of data collection according to category are detailed below:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('4.1. Personal Data: Personal data is collected to:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To allow the identification of the user within the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To facilitate communication between users of the platform, such as Renters and Rentees.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To protect the security of the platform and prevent fraud, including verification of user identity.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022   To provide assistance and support in case of queries or disputes.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To send important notifications about the account, transactions and changes in Rentify\'s services.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.2. Identity Documents and Verification: Rentify requests identity documents for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To verify the identity of users and ensure that they meet the requirements to use the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To prevent fraud, identity theft and other illegal activities within the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To facilitate the resolution of disputes and claims in case of damage, loss or theft of items.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To provide information to the competent authorities in the event of incidents related to fraud or theft of property.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To ensure that the Rentee\'s identity document matches that registered on the platform at the time the item is collected.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                   SizedBox(
                  height: getHeight(10),
                ),
                Text('4.3. Registration Data and User Account: Registration data and user account are collected to:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Allow access to and use of the platform through secure credentials.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To personalize the user experience and manage account preferences.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To synchronize the account with third-party authentication providers (Google, among others).',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To maintain a history of transactions and activities carried out on the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.4. Payment Data: Financial and payment data is collected for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To process payments for rentals and security deposits.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To facilitate refunds or deposit deductions in the event of damage to the rented item.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To manage billing and maintain a payment history.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To apply the Rentify commission to each transaction between Renter and Rentee.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To detect and prevent fraudulent transactions.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.5. User Content: User-generated content is collected for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To allow the publication of articles on the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To document the condition of the articles before and after the rental by means of photographs.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To facilitate communication between users through the internal messaging system.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To allow the electronic signature of rental agreements within the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To enable the system of ratings and reviews between users to build trust.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.6. Usage Data: Rentify collects data on user interaction with the platform for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To improve functionality and user experience within the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To detect and fix errors on the website or mobile application.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To analyze usage trends and adapt the platform to user needs.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To optimize the experience of searching for and recommending items.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.7. Automatically Collected Data: The technical information collected automatically is used to:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  Ensure the compatibility of the platform with different devices and browsers.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Optimize the performance of the website and the mobile application.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Prevent and detect possible security threats and unauthorized access.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Manage the stability and operability of the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 
                        SizedBox(
                  height: getHeight(10),
                ),
                Text('4.8. Analytical Data: Rentify collects analytical data for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To evaluate the performance and usability of the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To identify areas for improvement in navigation and in user interaction with the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To implement improvements in the user interface and in the rental experience.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To analyze behavior patterns and adapt the platform to user preferences.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.9. Contact Data: Contact details are collected for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To provide assistance and technical support to users.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To respond to queries and manage requests sent via the contact form.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To facilitate communication in the resolution of disputes or problems with rentals.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                   Text('\u2022  To notify relevant updates about the platform, terms and conditions or privacy policies.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(10),
                ),
                Text('4.10. Geolocation Data: The collection of geolocation data is carried out for the following purposes:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                 Text('\u2022  To allow users to find and rent items in their vicinity.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To improve the accuracy of recommendations for items available in the user\'s area.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  To verify the location from which the platform is accessed as a security measure.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  SizedBox(
                  height: getHeight(5),
                ),
                Text('Users can manage their privacy and geolocation preferences within their account and device settings.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('5. HOW WE SHARE INFORMATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The personal information of our customers and users is an important and fundamental part of our platform. Under no circumstances will we sell or share information with third parties that has not been previously authorized by the user or owner of the personal data. We share user information only and exclusively as described below.\n6.1. Third-Party Service Providers. We use third-party services to perform certain functions on our platform. Some of these functions and services include: hosting the mobile application in the application stores (App Store and Google Play), hosting the website, processing payments (Stripe), data storage services, sending emails, and performing tracking and analysis functions on the platform. These third-party services and tools may have access to personal information needed to perform their functions, but may not use that information for other purposes. Information shared with these third-party services will be treated and stored in accordance with their respective privacy policies and our privacy policy. \n6.2. Notifications and communications. Rentify can communicate with you and send you automatic notifications through the website and the application and by email, push notification, text message (SMS) or by telephone, to keep users informed about updates, activities and other relevant aspects of the platform. To this end, users\' contact details, such as their email address, may be shared with third-party services specializing in the sending of push notifications and emails. Users have the option to manage notifications through their user account settings, where they can enable or disable notifications according to their preferences. In the case of emails, they can also opt out of receiving additional communications by using the “unsubscribe” option available in certain emails. Rentify undertakes to use contact details only for purposes related to the activities of the platform and to ensure that any third-party services managing such communications comply with applicable data protection and confidentiality regulations. Users can contact Rentify if they need additional help managing their notification or communication preferences.\n6.3. Business Transfers. In the event that Rentify creates, merges with, or is acquired by another entity, your information will most likely be transferred. Rentify will email you or place a prominent notice on our platform before your information becomes subject to another privacy policy.\n6.4. Protection of Rentify and others. We release personal information when we believe release is appropriate to comply with the law, enforce or apply our Terms and conditions and other agreements, or protect the rights, property, or safety of Rentify, our users or others. This includes exchanging information with other companies and organizations for fraud protection and credit risk reduction.\n6.5. With Your Consent. Other than as set out above, you will receive notice when a identifiable information about you might go to third parties, and you will have an opportunity to choose not to share the information.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('6. DATA BREACH NOTIFICATIONS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('In the event of a security breach that compromises the confidentiality of the personal data of our users, Rentify undertakes to notify those affected in a timely manner. This notification will be made through the means of contact that have been provided by the user on our platform. We will take all reasonable measures to protect the information and remedy any situation that compromises the security of your data.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('7. INTERNATIONAL DATA TRANSFER',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify may transfer users\' personal data outside their country of origin due to the use of hosting, storage and processing services provided by third parties that operate servers located in different countries. These transfers are necessary to guarantee the continuous functioning of the platform and provide an efficient user experience. Although Rentify is based in Canada, the technological infrastructure used may involve data being stored or processed in jurisdictions with data protection laws that differ from those in Canada or the country of origin of the data. By using Rentify, users consent to the transfer, storage and processing of their data on servers located outside their country of residence, recognizing that such transfers are necessary for the operation of the platform. Rentify undertakes to take all reasonable measures to protect the integrity and security of personal data during such international transfers.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('8. PROTECTION OF YOUR INFORMATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('We grant access to your personal information only to those outside persons or services that have a legitimate need to know it and in accordance with our privacy policy. We adhere to industry-recognized security standards to protect your personal information, both during transmission and in storage. However, it is important to note that no method of transmission over the Internet or electronic storage is foolproof and 100% secure. Therefore, while we at Rentify strive to implement commercially viable data protection methods, we cannot ensure absolute security of your personal information. We undertake not to sell, distribute or transfer your personal data to unauthorized third parties, unless we have your explicit consent or are required by law to do so.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('9. RIGHTS ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Users who provide information through our platform, as data subjects, have the right to access, rectify, download or delete their information, as well as to restrict and oppose certain processing of their information. While some of these rights apply generally, others only apply in certain limited circumstances. These rights are described below:',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
SizedBox(
                  height: getHeight(5),
                ),
                        Text('\u2022  Access and portability: to access and know what information is stored on our servers, you can send us your request through our contact information.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Rectification, restriction, limitation and deletion: You may also rectify, restrict, limit or delete much of your information.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Right to be informed: Users of our platform will be informed, upon request, about what data we collect, how it is used, how long it is kept and whether it is shared with third parties.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Object: Where we process your data based on our legitimate interests, as explained above, or in the public interest, you may object to this processing in certain circumstances. In such cases, we will stop processing your information unless we have legitimate grounds to continue processing it or where necessary for legal reasons.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Withdraw consent: Where you have previously given your consent, for example to allow us to process and store your personal information, you have the right to withdraw your consent to the processing and storage of your information at any time. For example, you can withdraw your consent by updating your settings or by emailing us. In certain cases, we may continue to process your information after you have withdrawn your consent if we have a lawful basis for doing so or if your withdrawal of consent was limited to certain processing activities.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Complaint: If you wish to lodge a complaint about our use of your information (and without prejudice to any other rights you may have), you have the right to do so with your local supervisory authority. Users may exercise all of these rights by contacting us via the contact information or contact page.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  Text('\u2022  Rights related to automated decision-making, including profiling: Users may request that we provide them with a copy of the automated processing activities we conduct if they believe that data is being unlawfully processed.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  
                  SizedBox(
                  height: getHeight(5),
                ),
                  Text('Users or holders of personal data provided through the platform may exercise these rights over their personal data at any time and without limitation by sending their request through our contact information.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  
                SizedBox(
                  height: getHeight(15),
                ),
                Text('10. RIGHT OF EDITING AND DELETION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('We are committed to ensuring that our users maintain full control over their data. We therefore grant users the explicit right to modify or delete any information they have provided to the platform. Users may exercise this right directly through their user account by facilitating the editing or deletion of data such as their personal information, profile information, etc. In the event that certain requests cannot be handled through the user account, users may contact us through our contact information to make the necessary edits or deletions. Our approach is designed to ensure that users have constant and effective control over their data, allowing them to manage their information in a way that protects their privacy and autonomy.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('11. PROTECTION OF CHILDREN\'S ONLINE PRIVACY',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('We comply with the requirements of national and international data protection regulations regarding the protection of personal data of minors. We do not collect any information from children under the age of 13 (minimum age allowed to collect and process information without parental or legal guardian consent). If we become aware that a child under the age of 13 has provided us with personal information, we will take steps to delete such information. ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('12. THIRD PARTIES',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Except as expressly included in this privacy policy, this document addresses only the use and disclosure of information Rentify collects from you. If you disclose your information to others, whether other users or Rentify vendors, different rules may apply to their use or disclosure of the information you disclose to them. Rentify does not control the privacy policies of third parties, and you are subject to the privacy policies of those third parties where applicable. Rentify is not responsible for the privacy or security practices of another Internet platform, including those linked to or from the Rentify platform. Please review the privacy policies of third-party websites or services that you access through the Rentify platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('13. CHANGES TO PRIVACY POLICY',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('We reserve the right to change our privacy policy at any time. Changes will be promptly notified to our users and posted on the website. Your continued use of our website and services following these changes constitutes acceptance of the changes.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('14. CONTACT INFORMATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('If you have questions or concerns about this privacy policy and the treatment and security of your data, please contact us through our contact forms or by using the following contact information:\nRentify.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                Text('Email: info@rentifyworld.com',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp, fontWeight: FontWeight.bold)),
                SizedBox(
                  height: getHeight(15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}