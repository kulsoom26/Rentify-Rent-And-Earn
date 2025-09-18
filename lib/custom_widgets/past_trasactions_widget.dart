// import 'package:flutter/material.dart';
// import 'package:rental_app/custom_widgets/custom_button.dart';
// import 'package:rental_app/models/booking_model.dart';
// import 'package:rental_app/utils/app_colors.dart';
// import 'package:rental_app/utils/app_styles.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';

// Widget pastTransactions(BookingModel booking,
//     {double bottomPadding = 0, double rightPadding = 0}) {
//   return Container(
//     width: getWidth(335),
//     margin: EdgeInsets.only(right: rightPadding, bottom: bottomPadding),
//     padding:
//         EdgeInsets.symmetric(horizontal: getWidth(16), vertical: getHeight(17)),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(8),
//       boxShadow: [
//         BoxShadow(
//           color: kPrimaryColor.withOpacity(0.05),
//           blurRadius: 3.2,
//           spreadRadius: 0,
//           offset: const Offset(0, 3),
//         ),
//       ],
//     ),
//     child: Column(
//       children: [
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Center(
//               child: Image.asset(
//                 booking.product.images[0],
//                 height: getHeight(90),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(right: getWidth(55)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(booking.product.productName,
//                       style: AppStyles.blackTextStyle().copyWith(
//                           fontSize: 16.sp, fontFamily: 'SFProDisplay')),
//                   SizedBox(height: getHeight(4)),
//                   Text(booking.rentalPeriod,
//                       style: AppStyles.greyTextStyle().copyWith(
//                           fontSize: 13.sp, fontFamily: 'SFProDisplay')),
//                   SizedBox(height: getHeight(12)),
//                   Text('\$${booking.product.totalAmount}',
//                       style: AppStyles.blackTextStyle().copyWith(
//                           fontSize: 18.sp,
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'ClashDisplay')),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         SizedBox(height: getHeight(12)),
//         CustomButton(
//             height: 54, textSize: 16, title: 'Status: Completed', onTap: () {})
//       ],
//     ),
//   );
// }
