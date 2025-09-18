import 'package:flutter/material.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

AppBar customAppbar({
  required String title,
  Color textColor = kBlackShadeColor,
  double fontSize = 18,
  String? fontFamily,
  VoidCallback? onBackButtonTap,
  List<Widget>? actions
}) {
  return AppBar(
    surfaceTintColor: kBgColor,
    toolbarHeight: getHeight(56),
    leading: InkWell(
      onTap: onBackButtonTap,
      child: onBackButtonTap!=null ? Icon(
        Icons.arrow_back_ios,
        color: kBlackShadeColor,
        size: 18.sp,
      ) : const SizedBox.shrink(),
    ),
    title: Text(
      title,
      style: AppStyles.blackTextStyle().copyWith(
        fontSize: fontSize.sp,
        fontWeight: FontWeight.w600,
        color: textColor,
        fontFamily: fontFamily,
      ),
    ),
    actions: actions,
    centerTitle: true,
  );
}
