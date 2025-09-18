import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_styles.dart';

class CustomErrorMsg extends StatelessWidget {
  final String errorMsg;
  final Alignment? alignment;
  const CustomErrorMsg({super.key, required this.errorMsg, this.alignment});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment ?? Alignment.topRight,
      child: Text(
        errorMsg,
        style: AppStyles.blackTextStyle().copyWith(
          fontSize: 15.sp,
          color: Colors.red,
        ),
      ),
    );
  }
}
