import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/controller/rentee_profile_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TermsConditionsScreen extends GetView<RenteeProfileController> {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: customAppbar(
        title: "Terms & Conditions",
          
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
                Text('Rentify is owned and operated by 2671721 Alberta LTD.\nThese are the terms and conditions for: \n\u2022  Rentify mobile application (Available on Google Play and App Store)\n\u2022  https://rentifyworld.com\nBy using the platform, you agree to these terms and conditions and our privacy policy. In these terms and conditions, the words “platform” refer to the Rentify mobile application and the Rentify website together, "we", "us", "our", and "Rentify" refers to 2671721 Alberta LTD, and "you" and "user", refers to you, the Rentify user.\nThe following terms and conditions apply to your use of the platform. This includes mobile and tablet versions, as well as any other version of Rentify accessible via desktop, mobile, tablet, social media or other devices.\nPLEASE READ THESE TERMS AND CONDITIONS CAREFULLY BEFORE USING OR OBTAINING ANY FUNCTIONALITY, INFORMATION OR CONTENT FROM THE PLATFORM. ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('1. ACCEPTANCE OF TERMS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('By accessing and using the Rentify platform, you agree to be fully bound by the terms and conditions set forth in this agreement. If you do not agree to any of the terms, you must refrain from using the platform or its services. We reserve the right to modify this agreement at any time. Any modifications will be effective upon posting on the platform. By continuing to use Rentify following the posting of a modification, you expressly agree to be bound by the updated terms. For this reason, we recommend that you review this agreement periodically to stay informed of any changes. By using the platform, you represent and warrant that you have full legal capacity, power and authority to enter into this agreement and to perform your obligations hereunder. You further confirm that you are not subject to any legal, contractual or other restriction that limits or prevents your ability to accept these terms and conditions. You warrant that you will use the platform in accordance with applicable laws and regulations and that your use will not infringe any third-party rights or contravene any applicable regulations. Your acceptance of this agreement constitutes a binding commitment by you and any entity you represent to adhere to the terms set forth herein and any additional policies posted on the platform. This commitment includes your obligation to ensure that all information provided during registration and use of the platform is truthful, accurate and up to date. Rentify will not be liable for any breach of these terms by users, and any violation of these terms may result in the suspension or termination of your access to the platform..',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                  // Text('\u2022  Visiting and browsing the Rentify website.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  // Text('\u2022  Downloading and installing the Rentify mobile application.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //  Text('\u2022  Using the functionalities of the platform in general.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Register and create an account on the platform, either through an email address or through third-party authentication providers such as Google.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Publish one or more items for rent on the platform (Renter).',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Rent an item through the platform (Rentee).',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Create and sign a rental agreement through the platform (Renter and Rentee).',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Make the payment of the rental amount and the security deposit required by the Renter.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Communicate with other users through the platform\'s internal messaging system.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Provide a review once a rental is complete (Renter and Rentee).',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                  //        Text('\u2022  Contact the Rentify team using the contact details and the contact form available on the platform.',
                  //   style: AppStyles.darkGreyTextStyle()
                  //       .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('2. NOTIFICATIONS AND COMMUNICATIONS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('By registering as a Rentify user, you agree that we may contact you and send you notifications related to the platform and other messages, such as changes in the characteristics of the service, news and special content, by email, push notifications, text message (SMS) or by phone. If you do not wish to receive these communications, you can configure your notifications through your account settings or you can send us a request through our contact information or, in the case of emails, you can use the “unsubscribe” option included in the emails.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('3. USER REGISTRATION AND PROFILE',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Users who wish to use Rentify\'s services must register and create an account on the platform. Registration can be done by providing a valid email and phone number, or by linking a third-party account, such as Google. By completing the registration process, the user represents and warrants that all information provided is true, accurate, current and complete, and agrees to keep it updated at all times. Each user is responsible for the security and confidentiality of their access credentials, as well as for all activities carried out through their account. Rentify will not be responsible for unauthorized access, improper use or any other activity that compromises the security of the user\'s account. In case of suspicion of unauthorized use or security breach, the user must immediately notify Rentify so that appropriate measures can be taken. Each user may only have one (1) active account on the platform. It is not permitted to create multiple accounts, regardless of whether different emails or authentication methods are used, unless Rentify expressly authorizes such duplication of accounts. Failure to comply with this provision may result in the suspension or cancellation of all associated accounts. Rentify allows users to operate on the platform in two ways: as a Renter or as a Rentee. The user can switch between these roles in their account, depending on whether they want to offer items for rent or rent items posted by other users. The Renter is responsible for posting the items they wish to rent and for providing accurate descriptions, item conditions and specific rental terms. They must also verify the identity of the Rentee at the time of collection of the item and follow the rules of the platform to ensure a safe and reliable rental process. The Rentee is responsible for renting items through the platform and complying with the conditions established by the Renter. They must make the corresponding payments, comply with the agreed rental period and return the items in the same condition in which they received them. Rentify reserves the right to suspend or cancel any user account in the event of non-compliance with the terms and conditions, fraudulent activities, improper use of the platform or any other conduct that may affect the security or integrity of the services. The suspension or cancellation of an account shall not exempt the user from their outstanding obligations, including payments for ongoing rentals, unresolved disputes or any other commitments arising from the use of the platform. Users can close their account at any time through the options available on the platform. However, Rentify may retain certain account information in accordance with its data retention policies and in compliance with its legal and regulatory obligations.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('4. PUBLISHING ITEMS FOR RENT',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Users who use the Rentify platform as Renters may publish items available for rent using the functionality enabled for this purpose within their user account, through the “Add-Item” section. The publication process will require the Renter to complete the corresponding form accurately and in detail, providing all the necessary information so that the item can be evaluated and selected by potential Rentees. The Renter must include a clear and truthful description of the item, specifying its essential characteristics, conditions of use, possible restrictions and any other relevant information that allows users to adequately understand the condition and functionality of the item offered. They must also establish the rental price per day, the value of the security deposit required for the rental, and the geographical location of the item, which will serve as the pick-up and drop-off point. It will also be the Renter\'s obligation to upload current and representative photographs of the item, which clearly show its general condition and allow the Rentee to form a reasonable expectation about it. These images must be of sufficient quality, free of misleading or manipulated content, and accurately reflect the physical and functional condition of the item at the time of publication. In the publication process, the Renter may choose to allow their contact number to be publicly visible in the listing of the item by checking the corresponding box. This option is voluntary and is intended to facilitate direct communication between the parties, should the Renter so wish. The Renter declares and guarantees that they have the ownership, control, legal right and full consent to offer the published item for rent, and that the item is in proper working condition. They also agree to keep the listing information up to date, to unpublish the item if it is no longer available, and to guarantee that the item offered for rent will be delivered in the described condition, without hidden faults or unreported defects. Rentify reserves the right, but not the obligation, to review, modify, suspend or eliminate any publication that, in its sole discretion, does not meet the requirements of quality, clarity or veracity demanded by the platform, or that in any way may negatively affect the user experience or the integrity of the service. The publication of items on the Rentify platform constitutes a binding offer to rent the item under the terms and conditions set out in the listing. Therefore, the Renter agrees to respect the terms offered at the time a Rentee requests the rental, unless there is a justified cause that has been duly communicated.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
               
                SizedBox(
                  height: getHeight(15),
                ),
                Text('5. PROHIBITED ITEMS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('In order to guarantee legality, user safety, and the integrity of the Rentify platform, it is strictly forbidden to publish, offer, rent or make any attempt to transact in items that are illegal, dangerous, inappropriate or contrary to the rules of these Terms and Conditions. This prohibition applies both to items whose use or possession is restricted by law, and to those that, in Rentify\'s sole judgment, are inappropriate or incompatible with the values of the community.\nRentify reserves the right to review, modify, suspend, or remove any post that violates this section, as well as to suspend or cancel the offending user\'s account without prior notice.\nThe following list includes, but is not limited to, items expressly prohibited on the platform:\n\u2022  Firearms, knives, ammunition and explosives: Includes pistols, rifles, knives, bullets, grenades, fireworks, homemade explosives, functional or non-functional replicas, and related accessories.\n\u2022  Illegal or controlled substances: Includes drugs, narcotics, cannabis (where prohibited), psychotropic substances, as well as equipment related to the consumption or production of these substances.\n\u2022  Prescription drugs and medical devices: Includes prescription drugs, antibiotics, hormones, injectables, inhalers, pacemakers, defibrillators, medical tests, among others.\n\u2022  Hazardous materials, chemicals and toxic substances: Includes flammable, corrosive, reactive and radioactive products, pesticides, paints with toxic solvents, or any other substance that poses a risk to health or the environment.\n\u2022  Alcohol, tobacco and vaping products: Includes alcoholic beverages of any strength, cigars, raw tobacco, electronic cigarettes, vaping devices and nicotine cartridges.\n\u2022  Counterfeit products or replicas: Includes imitations of clothing, footwear, handbags, watches, electronic products and any other items that infringe trademarks, patents or copyrights.\n\u2022  Property stolen or obtained by illegal means: Any item for which the Renter cannot prove legitimate ownership or lawful possession.\n\u2022  Items that infringe intellectual property rights: Includes unauthorized copies of books, software, movies, music, video games, patents, logos and other protected materials.\n\u2022  Items with hateful, discriminatory or violent content: Any item that contains or promotes hate speech based on race, religion, gender, sexual orientation, disability or origin, or that incites violence or intolerance.\n\u2022  Pornographic or sexually explicit material: Includes movies, magazines, sex toys, items with graphic sexual content, and any object intended for sexual stimulation.\n\u2022  Items that exploit, abuse or endanger children or vulnerable people: Includes content inappropriate for minors, objects that promote child abuse, and items that may facilitate exploitation or abuse.\n\u2022  Content that promotes self-harm, suicide or illegal activities: Includes publications or items that incite or normalize risky behavior, self-inflicted violence or criminal acts.\n\u2022  Live animals or wildlife products: Includes pets, livestock, insects, as well as products derived from protected or wild animals.\n\u2022  Parts of the human body, fluids or remains: Includes organs, blood, breast milk, human hair for unauthorized purposes, teeth, bones or other human remains.\n\u2022  Items made from endangered or protected species: Includes products derived from ivory, endangered species skins, shells, feathers or any part of species listed as protected.\n\u2022  Bank accounts, credit cards or personal financial information: Includes any form of bank details, active or inactive cards, digital accounts or non-transferable financial instruments.\n\u2022  False IDs, passports or documents: Includes any official document issued by a government authority, in original or copy, as well as any form of altered, expired, or falsified document.\n\u2022  Any item used for fraud, hacking or identity theft: Includes card readers, hacking software, key generators, databases with sensitive information, or tools designed to gain unauthorized access to systems or personal information.\n\u2022  Property issued by the government: Includes official uniforms, badges, plaques, police or military equipment, or other items that may give the appearance of authority.\n\u2022  Tickets for events that violate resale rules: Includes tickets or passes to concerts, sporting or cultural events when their resale is prohibited or regulated by the organizers or by law.\nRentify reserves the right to expand, modify or update this list at any time and without prior notice, as well as to take the measures it deems necessary to protect its users and the community in general. Violation of this section may result in the immediate suspension of the user\'s account, the cancellation of active transactions and, in serious cases, referral to the competent authorities.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('6. RENTAL PROCESS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Users registered on the Rentify platform will be able to rent items offered by other local users through the rental process enabled on the mobile application or website. To do so, the Rentee must browse through the listings published by the Renters, review the detailed information of each item and verify its availability through the calendar integrated in the listing itself. Once availability has been verified, the Rentee may select the start and end date of the rental.\nWhen confirming the reservation through the platform, the Rentee must make full payment for the selected rental period, calculated based on the daily rate indicated by the Renter, as well as pay the security deposit required by the Renter. The purpose of this deposit is to cover any damage or incidents related to the item during the period of use, in accordance with the provisions of these Terms and Conditions. Both amounts will be processed through the payment system enabled by Rentify.\nThe Rentify platform provides the parties with an internal messaging system to facilitate the coordination of the delivery and collection of the item. The Renter and the Rentee may communicate freely through this channel to establish the place and exact time of collection, as well as to resolve any logistical details related to the rental.\nIn order to guarantee the security of transactions and prevent fraudulent activities, Rentify requires that all users provide and verify their official identity document in advance. At the time of collection of the item, the Renter must physically verify the identity of the Rentee by comparing the identity document presented with the one registered and stored on the platform. The collection of the item cannot take place if this verification is not satisfactory.\nBefore the actual delivery of the item, both parties must upload to the platform a set of four (4) photographs that clearly reflect the condition of the item at the time prior to the start of the rental. These images will form part of the transaction file and will serve as documentary support for the original condition of the item.\nOnce the identity of the Rentee has been verified and the condition of the item has been confirmed, the parties may generate and electronically sign a rental agreement through the functionality available on the platform, which will establish the specific conditions of the rental, including the agreed period, the daily rate, the amount of the deposit, the responsibilities of the parties and any other additional agreements they deem pertinent.\nAt the end of the rental period, the Rentee must return the item to the same location where it was collected, at the agreed date and time, and in the same condition in which it was received, except for reasonable wear and tear from normal use. In the event that the Rentee requires an extension of the originally agreed period, they may request an extension through the platform, subject to the Renter\'s approval. If the extension is approved, the Rentee must immediately pay the additional charge corresponding to the extra days requested, calculated according to the same daily rate previously agreed.\nUpon return of the item, both parties must again upload four (4) photographs documenting the condition of the item at the end of the rental. These images will be used to validate compliance with the agreed conditions and verify that the item was returned in proper condition.\nRentify does not participate in the delivery or return of rented items, so it is exclusively up to the parties to coordinate these aspects directly. However, Rentify may provide technological tools to generate electronic records of the transaction, including rental agreements, photographic records, payment receipts and other elements associated with the process.\nThe use of the platform to rent items implies the express acceptance of this procedure and compliance with each of the stages described herein. Failure to complete any of the aforementioned steps, as well as non-compliance with the corresponding obligations by the Renter or the Rentee, may result in the suspension of the account, cancellation of future reservations and other measures that Rentify deems necessary to protect the security and trust in the operation of the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                SizedBox(
                  height: getHeight(15),
                ),
                Text('7. RULES FOR RENTEE',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Users who use the Rentify platform as Rentee are obliged to strictly comply with the rules of behavior, proper use and return of the rented items, in accordance with the provisions of these Terms and Conditions. When making a reservation on the platform, the Rentee agrees to respect the agreed rental period, keep the item in good condition, return it in a timely manner, and act diligently and in good faith at all stages of the process.\nFailure to comply with these rules may result in the application of additional charges, the automatic deduction of funds, the suspension of the user\'s account, the referral of the case to external collection services, and any other measure that Rentify deems reasonable and proportionate to protect the integrity of the system and the rights of other users.\nThe specific rules applicable to Renters are detailed below:\n\u2022  The Rentee must collect the rented item on the date and at the time agreed with the Renter, and return it in the same condition in which it was received, except for reasonable wear and tear from normal use.\n\u2022  The item must be returned no later than the date and time established as the “Return Deadline”, as agreed in the reservation or in the rental agreement generated through the platform.\n\u2022  If the Rentee returns the item after the Return Deadline, Rentify reserves the right to charge the Rentee a penalty equal to up to two times (2x) the original daily rates for each additional day of delay. This amount will be deducted directly from the Rentee\'s account or wallet, without requiring prior notification or consent.\n\u2022  If the Rentee does not return the item within a maximum period of seven (7) calendar days from the Return Deadline, or if Rentify reasonably believes that the item has been substantially damaged, altered or rendered unusable by the Rentee, Rentify reserves the right to deduct from the Rentee\'s account an amount equivalent to the Estimated Value of the item, as established by the Renter at the time of publication of the article. This deduction may be made without the need for additional consent from the Rentee.\n\u2022  In case of partial damage to the rented item, the Rentee agrees to pay the corresponding cost of repair or compensation, as determined by Rentify after reviewing the documentation and photographs provided.\n\u2022  If the Rentee refuses to cover the damages caused or any outstanding amount owed to both Rentify and a Renter within the period granted for this purpose, Rentify reserves the right to initiate a debt recovery process through third-party collection agencies. The Rentee accepts that the costs, expenses and fees derived from the use of said collection services will be added to the total debt and will be their exclusive responsibility.\n\u2022  The Rentee may not sublet, modify, dismantle, resell or use the rented item for purposes other than those previously agreed or reasonably expected based on the nature of the object.\n\u2022  Any attempt to conceal, retain, intentionally damage, substitute or misappropriate a rented item will be considered a serious breach of these Terms and may be reported to the competent authorities, without prejudice to any corresponding legal action.\nRentify reserves the right to monitor the behavior of users on the platform and to take proportionate disciplinary action in case of repeated infringements, including the cancellation of active reservations, the loss of access to future functions of the platform or the definitive termination of the account. The continued use of the platform by the Rentee implies the express and irrevocable acceptance of these rules.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('8. DISPUTES BETWEEN USERS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('In the event that, at the end of the rental period, the Renter detects damage to the item returned by the Rentee, both parties must, in the first instance, attempt to resolve the conflict amicably through the internal messaging system of the Rentify platform. The Renter may propose a reasonable amount corresponding to the cost of repair or compensation for the damage suffered, and the Rentee may accept or reject this amount. In the event that both parties reach an agreement, Rentify will deduct the agreed amount directly from the security deposit retained at the time of booking, transferring it to the Renter and refunding the remaining balance, if any, to the Rentee.\nIf, after a reasonable period of time, the Renter and the Rentee fail to reach an agreement, either party may initiate a formal dispute process through the platform. The dispute will be evaluated by Rentify\'s customer service team, who will act as an impartial mediator to analyze the facts and resolve the conflict based on the available elements. The Rentify team will review all documentation related to the transaction, including, without limitation:\n\u2022  Photographs of the item taken before and after the rental,\n\u2022  Messages exchanged between the parties through the internal messaging system,\n\u2022  The electronically signed rental agreement,\n\u2022  Any other documents or evidence that the parties wish to provide.\nBased on this review, Rentify will objectively and reasonably determine the existence and extent of the damage, and, if applicable, the portion of the security deposit that should be paid to the Renter as compensation. Rentify\'s decision in the dispute resolution process will be final and binding on both parties, without prejudice to any rights they may have in other external instances.\nIn situations where the rented item is not returned by the Rentee or there are strong indications of theft, the Renter must file a police report with the competent authorities as soon as possible and send a scanned copy of the report to the Rentify team through the official means of contact provided. Once the police report has been received, Rentify may collaborate with the authorities by providing the Rentee\'s personal and identification information, including a copy of the identity document previously verified and stored on the platform, in accordance with applicable legislation on data protection and collaboration with judicial authorities.\nRentify does not guarantee or assume responsibility for the recovery of unreturned or stolen items, but it undertakes to offer its full collaboration to the authorities in the investigation process.\nLikewise, Rentify reserves the right to suspend or cancel the account of any user who, in the reasonable opinion of the platform, has engaged in fraudulent conduct, contractual breaches or any act that poses a risk to other users or to the integrity of the service.\nThe parties recognize and accept that Rentify\'s dispute resolution system constitutes an internal mediation mechanism whose objective is to facilitate a fair and agile solution to conflicts arising from the use of the platform, without replacing judicial or extrajudicial mechanisms available under law.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('9. REVIEWS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Once the rental period has ended and the item has been returned, both the Renter and the Rentee may leave a review using the functionality provided on the Rentify platform. The purpose of the review system is to foster transparency, trust and responsibility among users, as well as to provide the community with useful information about the rental experience, the quality of the item and the behavior of the parties involved.\nReviews must be written honestly, objectively and respectfully, reflecting the actual experience during the transaction. Users agree not to include in their reviews content that:\n\u2022  Contains offensive, discriminatory, defamatory language or constitutes harassment.\n\u2022  Includes personal data or confidential information of the other party, such as full name, address, telephone number or other identifying information.\n\u2022  Contains false or misleading statements or statements that are not directly related to the transaction carried out.\n\u2022  Is intended to manipulate, intimidate, blackmail or unfairly damage the reputation of the other user. \n\u2022  Promotes activities that are illegal or contrary to Rentify\'s Terms and Conditions.\nRentify does not intervene in the writing or editing of reviews posted by users and is not responsible for the opinions expressed therein. However, Rentify reserves the right, but not the obligation, to review, moderate, edit, or delete any review that, in its sole discretion, violates the provisions of these Terms and Conditions, affects the integrity of the platform, or violates the rights of third parties.\nThe published reviews will become part of the profile of the evaluated user and may be consulted by other users of the platform when considering future transactions. Each user acknowledges that their reputation within the Rentify community will depend, in part, on the quality and content of the reviews received.\nThe issuance of a review is not mandatory, but once sent, it cannot be modified or deleted directly by the user, unless its revision is expressly requested from the Rentify team for justified and duly accredited reasons.\nRentify reserves the right to restrict access to the review system to those users who use it abusively or contrary to the spirit of the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),

                  
                SizedBox(
                  height: getHeight(15),
                ),
                Text('10. CHAT AND MESSAGING',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The platform contains chat areas or messaging services to enable communication between users. The user may only use the chat or messaging service to send and receive messages that are relevant and specific to the purposes of the platform. The user may NOT use the chat or messaging service available on the platform to perform any of the following actions:\n\u2022  Send messages that are defamatory, violent, profane, harassing, obscene, threatening or messages that otherwise violate the legal rights of users or third parties, including Rentify staff.\n\u2022  Send messages of a sexual or pornographic nature.\n\u2022  Send messages that promote illegal activities.\n\u2022  Conduct or forward surveys, contests, pyramid schemes or chain letters.\n\u2022  Impersonate another person or user or allow any other person or entity to use your account to send messages or otherwise use your account.\n\u2022  Repeatedly send the same message. Spamming is strictly prohibited.\n\u2022  Imply or assert that any statement you make is endorsed by Rentify, without Rentify\'s prior written consent.\n\u2022  Post offensive and/or harmful messages, including, but not limited to, content that advocates, supports, condones or promotes racism, bigotry, hatred or physical harm of any kind against any individual or group of individuals.\n\u2022  Use the platform to collect personal data from users.\nAny breach or violation of the provisions contained in these terms may result in the suspension of the offending user\'s account, with or without notice and without the right to compensation.\nRentify reserves the absolute right to alert and notify the competent authorities of any suspicious, fraudulent, illegal activity or activity that violates these terms and conditions. If behavior is detected that may constitute a crime, a legal violation or a threat to the security of the platform or other users, Rentify may provide law enforcement agencies with the information necessary for them to carry out the corresponding investigations or prosecutions, in accordance with applicable laws. ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('11. COMMISSIONS AND WITHDRAWALS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('For the use of the platform and the services that Rentify makes available to users to facilitate the rental of items, commissions will be applied to transactions made between Renters and Rentees. Rentify charges a ten percent (10%) commission to the Rentee at the time of payment for the reservation, and an additional ten percent (10%) commission to the Renter, automatically deducted before they receive the funds corresponding to the transaction. Overall, Rentify receives a total commission of twenty percent (20%) of the value of the transaction.\nThe remaining amount, after the commission corresponding to the Renter has been applied, will be credited to the Renter\'s digital wallet within the platform. This balance can be viewed from their account and will be available for withdrawal once the rental period is over and it has been verified that there are no active disputes. Withdrawals can be made using any of the payment methods enabled by Rentify at that time, and the Renter will be responsible for providing accurate and up-to-date information about their destination account.\nWithdrawals are processed through external payment service providers, which may apply additional commissions or fees per transaction. Rentify does not receive income from these fees and will not be responsible for charges applied by third parties or for delays, rejections or errors arising from the external processing of the withdrawal. \n user agrees to bear all costs associated with the withdrawal of funds when such charges are established by the external provider.\nRentify may, for security or regulatory compliance reasons, establish temporary hold periods on funds available in the Lessor\'s wallet, especially when there are ongoing disputes, suspicious activity, or pending identity verification. In such cases, the user will be informed of the reasons and estimated time frames for the release of the funds.\nUpon completing a transaction on the platform, both the Rentee and the Renter expressly accept the application of these fees, their automatic deduction and the terms related to the withdrawal of funds, without the need for additional authorizations.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('12. INFORMATION SECURITY',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify is committed to protecting the security and confidentiality of its users\' personal information and to taking reasonable technical and organizational measures to prevent unauthorized access, loss, alteration or improper disclosure of personal data processed within the framework of the platform. The use of Rentify implies that users accept and respect these obligations, both with regard to the protection of their own information and that of other users.\nIn this sense, the Renter and the Rentee expressly agree not to store, collect, duplicate, distribute or use personal information of other Rentify users (including, without limitation, names, addresses, telephone numbers, identity documents, photographs or any other personal data) without the prior, express and specific consent of the owner of such information. This prohibition remains in force even if such information is accessible in the context of a legitimate transaction within the platform. Failure to comply with this provision may be considered a serious offense and will result in the sanctions that Rentify deems appropriate, including account termination and notification to the competent authorities, if applicable.\nIn order to verify the identity of users and ensure a secure environment for transactions, Rentify is required to collect, store and maintain a valid method of identity verification for all users, whether by means of an official identity document, driver\'s license or passport. This information is treated with strict confidentiality and is only kept for as long as is necessary for the legitimate purposes of operating the platform, such as account verification, dispute resolution or compliance with legal requirements.\nDuring the rental process, and exclusively for the purpose of validating the identity of the Renter to the Rentee, Rentify may allow a fragment or reduced version of the identity document registered on the platform to be temporarily displayed. This action is intended to confirm that the person delivering the item is indeed the account holder, without providing the Rentee with permanent, downloadable or transferable access to such information.\nIn exceptional and justified situations, such as in the case of loss, significant damage, non-return or theft of an item, Rentify may disclose the identity document or other relevant data of the user involved to the police authorities, upon formal request and always within the framework of a valid legal process. This collaboration is carried out in accordance with the applicable legal obligations and for the sole purpose of facilitating a legitimate investigation or protecting the rights of other users.\nUsers acknowledge and accept that, by using the Rentify platform, their information will be processed in accordance with these Terms and Conditions and the current Privacy Policy, and that Rentify may take the necessary measures to guarantee data security and regulatory compliance. Any attempt to breach the security of the information on the platform, whether through improper access, fraudulent use, data extraction or identity theft, will be considered a serious breach of the agreement and may give rise to civil, criminal or administrative liability.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('13. LIMITATION OF LIABILITY',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify acts exclusively as a technology platform that allows users to connect with each other to publish, reserve, rent and manage personal items on a peer-to-peer basis. Rentify is not a party to the rental agreement between the Renter and the Rentee, does not own, inspect or guarantee the items offered through the platform, and does not intervene in the delivery, safekeeping, return or use of such items. Consequently, Rentify assumes no responsibility for the fulfillment of the obligations assumed by users in the context of a transaction, nor for the condition, availability, legality, quality, safety or suitability of the rented item, nor for the conduct of the users involved in the rental.\nUsers acknowledge that any interaction, negotiation, delivery, return, claim or use of the items is at their own risk. Rentify shall not be liable, under any circumstances, for any direct, indirect, incidental, consequential, punitive or special damages that may arise from the use or inability to use the platform or any item rented through it, including, but not limited to, economic losses, property damage, personal injury, reputational damage, loss of data, loss of profit or any other damage related to:\n\u2022  the relationship, communication or transaction between Renter and Rentee;\n\u2022  the delivery, use, misuse, loss, theft or return of an item;\n\u2022  the veracity or inaccuracy of the information provided by users;\n\u2022  the identity, conduct, behavior or negligence of any user;\n\u2022  the impossibility of contacting, locating or coordinating with the other user;\n\u2022  the use of false documents or impersonated identities;\n\u2022  unauthorized access to accounts or personal data;\n\u2022  any content posted by users on the platform; interruptions, errors, system crashes, loss of connectivity or maintenance of the platform.\n\u2022  unauthorized access to accounts or personal data;\n\u2022  any content posted by users on the platform;\n\u2022  interruptions, errors, system crashes, loss of connectivity or maintenance of the platform.\nRentify makes reasonable efforts to verify the identity of users by collecting and reviewing official documents, but does not and cannot guarantee the authenticity, accuracy or veracity of the data provided, nor the future conduct of users once verified. Identity verification does not exempt users from conducting their own due diligence before entering into a transaction.\nIn the event that the rented item is not returned, is stolen or is seriously damaged, Rentify will not be liable for any losses suffered by the Renter. If a complaint is filed with the authorities, Rentify may collaborate by providing available identity verification information, in accordance with applicable regulations, but does not commit to or guarantee any results or compensation.\nThe services provided by Rentify are offered “as is” and “as available”. Rentify does not guarantee that the operation of the platform will be uninterrupted, error-free, secure or that it will meet the specific expectations of users. Rentify also does not guarantee that the listings, descriptions or calendars published by users will be accurate, up to date or free of omissions.\nNothing in these Terms and Conditions shall exclude or limit any liability that cannot be legally excluded or limited. Without prejudice to the foregoing, users accept that, to the maximum extent permitted by applicable law, Rentify\'s liability for any claim arising from the use of the platform shall be strictly limited and shall not include any form of liability for events attributable to third parties.\nThis liability limitation clause shall remain in force even after the termination of the contractual relationship between the user and Rentify, whatever the cause of such termination.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('14. LICENSE TO USE THE PLATFORM',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify grants the user a personal, worldwide, royalty-free, non-transferable, non-sublicensable, non-exclusive, non-sublicensable license to download and use the Rentify mobile application, available through the App Store and Google Play Services. This license includes access to modified versions, updates, upgrades, enhancements, extensions, add-ons and copies of the app, if available. The exclusive purpose of this license is to allow the user to access and use the functionalities offered by the platform in accordance with the terms and conditions set forth in this agreement.\nThe user agrees to use the platform diligently, lawfully and in full compliance with applicable regulations, refraining from any activity that is negligent, fraudulent, harmful or in any way compromises the integrity of Rentify, its services or the experience of other users. Use of the platform for actions that may damage the reputation, interests or rights of Rentify, its affiliates or third parties is strictly prohibited, including but not limited to:\n\u2022  Attempting to access unauthorized systems or reverse engineer the platform.\n\u2022  Employ automated techniques to interact with the platform in an unauthorized manner.\n\u2022  Engage in activities that may disrupt, overload or compromise the technical operation of the platform.\nRentify reserves the right, at its sole discretion, to suspend or terminate the user\'s access to the platform immediately and without liability to the user, in the event that any breach of the stated conditions is detected. This cancellation may be carried out with or without prior notice, depending on the nature and severity of the breach. In addition, Rentify reserves the right to take legal action if the improper use of the platform generates economic, technical or reputational damage to the company or third parties.\nThe user acknowledges that the license granted is revocable and that its continuity depends on full compliance with these conditions. Any unauthorized or prohibited use of the platform may result in the immediate termination of this license and the adoption of the necessary legal measures to protect the rights and interests of Rentify.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('15. COPYRIGHT',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('All Rentify content that does not belong to users, including, without limitation, names, logos, trademarks, images, text, graphics, videos, photographs, illustrations, software and other elements are protected by copyright, trademarks and/or other intellectual property rights owned and controlled by Rentify. You acknowledge and agree that all materials on Rentify are made available for limited, non-commercial, personal use only. Except as specifically provided herein, no material may be copied, reproduced, republished, sold, downloaded, posted, transmitted, or distributed in any way, or otherwise used for any purpose, by any person or entity, without the express prior written permission of Rentify. You may not add, delete, distort, or otherwise modify the material. Any unauthorized attempt to modify any material, to defeat or circumvent any security features, or to utilize Rentify or any part of the material for any purpose other than its intended purposes is strictly prohibited.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('16. COPYRIGHT INFRINGEMENT',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify will respond to all queries, complaints and claims related to the alleged infringement due to non-compliance or violation of the provisions contained in Canadian and international copyright laws and regulations. Rentify respects the intellectual property of others and expects users to do the same. If you believe, in good faith, that any material provided on the website infringes your copyright or other intellectual property rights, please submit your request through our contact information, with the following information:  \n\u2022  Identification of the intellectual property right that is allegedly infringed. All relevant registration numbers or a statement regarding ownership of the work should be included.\n\u2022  A statement that specifically identifies the location of the infringing material, in sufficient detail so that Rentify can find it on the platform. \n\u2022  Your name, address, telephone number and email address.\n\u2022  A statement by you that you have a good faith belief that the use of the allegedly infringing material is not authorized by the copyright owner, or its agents, or by law.\n\u2022  A statement by you, made under penalty of perjury, that the information in your notification is accurate, and that you are the copyright owner or authorized to act on its behalf.\n\u2022  An electronic or physical signature of the copyright owner or of the person authorized to act on the copyright owner\'s behalf.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('17. PROHIBITED ACTIVITIES',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The following activities are prohibited:\n\u2022  Access, monitor, reproduce, distribute, transmit, broadcast, display, sell, license, copy or otherwise exploit any content of the platform, including but not limited to, using any robot, spider, scraper or other automated means or any manual process for any purpose not in accordance with this agreement or without our express written permission.\n\u2022  Violate the restrictions in any robot exclusion headers on the platform or bypass or circumvent other measures employed to prevent or limit access to the platform.\n\u2022  Take any action that imposes, or may impose, in our discretion, an unreasonable or disproportionately large load on our infrastructure.\n\u2022  Deep-link to any portion of the platform for any purpose without our express written permission.\n\u2022  "Frame", "mirror" or otherwise incorporate any part of the platform into any other platforms or Service without our prior written authorization.\n\u2022  Attempt to modify, translate, adapt, edit, decompile, disassemble, or reverse engineer any software programs used by Rentify.\n\u2022  Circumvent, disable or otherwise interfere with security-related features of the platform or features that prevent or restrict use or copying of any content.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('18. DISCLAIMER OF WARRANTIES ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Because of the nature of the Internet Rentify provides and maintains the platform on an "as is", "as available" basis and makes no promise that use of the platform will be uninterrupted or entirely error free. We are not responsible to you if we are unable to provide our Internet Services for any reason beyond our control.\nExcept as provided above we can give no other warranties, conditions or other terms, express or implied, statutory or otherwise and all such terms are hereby excluded to the maximum extent permitted by law.\nYou will be responsible for any breach of these terms by you and if you use the platform in breach of these terms you will be liable to and will reimburse Rentify for any loss or damage caused as a result.\nRentify shall not be liable for any amount for failure to perform any obligation under this Agreement if such failure is due to the occurrence of any unforeseen event beyond its reasonable control, including, without limitation, Internet outages, communications outages, fire, flood, or any uncontrollable act of nature.\nThese terms do not affect your statutory rights as a consumer which are available to you.\nSubject as aforesaid, to the maximum extent permitted by law, Rentify excludes liability for any loss or damage of any kind howsoever arising, including without limitation any direct, indirect or consequential loss whether or not such arises out of any problem you notify to Rentify and Rentify shall have no liability to pay any money by way of compensation, including without limitation all liability in relation to:\n\u2022  Any incorrect or inaccurate information on the platform.\n\u2022  The infringement by any person of any Intellectual Property Rights of any third party caused by their use of the platform.\n\u2022  Any loss or damage resulting from your use or the inability to use the platform or resulting from unauthorized access to, or alteration of your transmissions or data in circumstances which are beyond our control.\n\u2022  Any loss of profit, wasted expenditure, corruption or destruction of data or any other loss which does not directly result from something we have done wrong.\n\u2022  Any amount or kind of loss or damage due to viruses or other malicious software that may infect a user\'s computer equipment, software, data or other property caused by persons accessing or using content from the platform or from transmissions via emails or attachments received from Rentify.\n\u2022  All representations, warranties, conditions and other terms which but for this notice would have effect.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('19. INDEMNIFICATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('You agree to indemnify, defend and hold harmless the platform, its officers, employees, affiliates and Content Creators against any claims, losses, damages, costs and expenses (including reasonable legal fees) resulting from or related to your misuse of the platform or violation of this clause.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('20. CHANGES',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('We may change the platform and these terms at any time, in our sole discretion and without notice to you. You are responsible for remaining knowledgeable about these terms. Your continued use of the platform constitutes your acceptance of any changes to these terms and any changes will supersede all previous versions of the terms. Unless otherwise specified herein, all changes to these terms apply to all users take effect. ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('21. INTEGRATION CLAUSE',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('This agreement together with the privacy policy and any other legal notices published by Rentify, shall constitute the entire agreement between you and Rentify concerning and governs your use of the platform.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('22. SEVERABILITY',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('If any section of these terms is held invalid, illegal or unenforceable, the validity, legality and enforceability of the remaining provisions shall not in any way be affected or impaired. Our failure to enforce or delay in enforcing any provision of these terms at any time does not waive our right to enforce the same or any other provision in the future.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('23. FORCE MAJEURE',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Rentify shall not be liable for any failure to perform due to causes beyond its reasonable control, including, without limitation, fortuitous events, acts of civil authorities, acts of military authorities, riots, embargoes, acts of nature and natural disasters, and other acts that may be due to unforeseen circumstances.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('24. TERMINATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Both the user and Rentify acknowledge that failure to comply with these terms and conditions may result in termination of the agreement between both parties.\nIn case of non-compliance by the user: If the user fails to comply with any of the terms set forth in these terms and conditions, Rentify reserves the right to unilaterally terminate the user\'s access to and use of the platform. Rentify may take this action without prior notice, and the User will automatically lose all rights to access and use the platform. Furthermore, Rentify shall not be liable for any loss of data or information associated with the user\'s account.\nIn case of non-compliance by Rentify: If Rentify fails to comply with its obligations under the agreed terms and conditions, the User shall be entitled to terminate the agreement and stop using the platform. The user shall notify Rentify in writing of the breach and allow a reasonable time for Rentify to remedy the situation. If Rentify does not remedy the breach within the set period, the user may proceed with the termination of the agreement.\nTermination of the agreement shall not release either party from any obligations and liabilities that have arisen prior to the date of termination. \nContinued use of the platform after termination of the agreement by either party shall imply acceptance of the conditions set forth in the terms and conditions in effect at that time.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('25. DISPUTE RESOLUTION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('Any dispute, claim or controversy arising between a user and Rentify in relation to these terms and conditions and the use of the website, will be resolved exclusively through alternative dispute resolution mechanisms, including mediation and arbitration, as detailed below.\nFirst, both parties agree to make every effort to resolve any dispute informally. This includes direct communication between the parties involved to identify and address concerns or disagreements quickly and efficiently. Users may contact Rentify via the contact information to raise any dispute. Rentify undertakes to respond within a reasonable period of time, providing an opportunity to resolve the problem without resorting to formal proceedings.\nIf the parties fail to resolve the dispute informally within thirty (30) days of the initial notification of the dispute, the dispute shall be submitted to mediation. Mediation shall be conducted before a neutral mediator selected by mutual agreement of the parties. If the parties fail to agree on a mediator within an additional fifteen (15) days, a mediator will be appointed through a recognized mediation agency. The costs of the mediation will be shared equally between the parties, and the mediation will be conducted in English and at a mutually agreed location or, if both parties agree, through a virtual platform.\nIf the mediation does not result in a resolution satisfactory to both parties, the dispute shall be resolved by binding arbitration in accordance with the applicable commercial arbitration rules or those of a similar internationally recognized body. The place of arbitration will be in Alberta, Canada. The language of the arbitration shall be English.\nThe arbitrator shall have exclusive authority to resolve the dispute, including the determination of the applicability and validity of these dispute resolution terms. The arbitrator\'s decision shall be final and binding on both parties and may be entered as a judgment in any court of competent jurisdiction. Unless prohibited by applicable law, the parties agree to waive any right to take the dispute to court or to participate in a class action.\nThis dispute resolution clause does not prevent Rentify from seeking injunctive or equitable relief in the event of a violation of intellectual property rights, misuse of the website, or any act that may cause irreparable damage, in which case it may proceed directly to a court of competent jurisdiction without exhausting alternative dispute resolution mechanisms.\nBy agreeing to these terms, users expressly waive any right to a jury trial and agree that all disputes shall be resolved in accordance with the procedures set forth in this clause, with the aim of minimizing the costs and time associated with formal litigation. The parties shall bear their own costs associated with mediation and arbitration, unless otherwise agreed or specifically provided for by the arbitrator.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('26. GOVERNING LAW AND JURISDICTION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('These terms and conditions shall be governed by and interpreted in accordance with the laws of Canada. Any dispute related to these terms and conditions shall be subject to the exclusive jurisdiction of the courts of Alberta, Canada. This applies unless binding arbitration is agreed to in the corresponding section. ',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('27. FINAL PROVISIONS',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('The use of our platform and the services offered on our platform is conditioned upon acceptance of and compliance with all terms and conditions set forth. This authorization to use our services does not extend to jurisdictions where these provisions are not respected or applied.\nOur commitment to compliance with these terms is strictly governed by applicable laws and legal process. Importantly, these terms do not restrict our ability to comply with legal or governmental requirements, including but not limited to those related to law enforcement and the use of our platform. Information provided or collected in connection with the use of our platform will be subject to these requirements.\nIn the event that any provision of these terms and conditions shall be declared invalid, illegal or unenforceable by any court or competent authority, such decision shall not affect the validity or enforceability of the remaining provisions. The failure or delay in enforcing any of these terms and conditions by us at any time shall not constitute a waiver of our rights to enforce such provision, or any other provision, in the future.\nWe reserve all rights not expressly granted herein, while at all times maintaining the protection of and respect for our intellectual property rights and prerogatives.',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
                SizedBox(
                  height: getHeight(15),
                ),
                Text('28. CONTACT INFORMATION',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.bold, color: kBlackColor)),
                SizedBox(
                  height: getHeight(10),
                ),
                Text('If you have questions or concerns about these terms, please contact us through our contact forms or by using the following contact information:\nRentify.\n(Insert contact information, email, phone, etc.)',
                    style: AppStyles.darkGreyTextStyle()
                        .copyWith(fontSize: 14.sp,)),
                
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