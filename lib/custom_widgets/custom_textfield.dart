import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String hintText;
  final bool isObscure;
  final double height;
  final double width;
  final Color borderColor;
  final Color fillColor;
  final Color hintColor;
  final bool isStyle;
  final TextInputType textInputType;
  final bool readOnly;
  final Widget? suffix;
  final Widget? prefix;
  final Widget? suffixText;
  final Function(String)? onChanged;
  final Function()? onTap;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final double borderRadius;
  final Color focusBorderColor;
  final Color focusColor;

  const CustomTextField({
    super.key,
    this.controller,
    this.focusNode,
    required this.hintText,
    this.isObscure = false,
    this.height = 70,
    this.width = double.infinity,
    this.borderColor = kGreyShade2Color,
    this.fillColor = kGreyShade1Color,
    this.hintColor = kGreyColor,
    this.isStyle = false,
    this.textInputType = TextInputType.text,
    this.readOnly = false,
    this.suffix,
    this.suffixText,
    this.prefix,
    this.onChanged,
    this.onTap,
    this.maxLines = 1,
    this.inputFormatters,
    this.borderRadius = 8,
    this.focusBorderColor = kPrimaryColor,
    this.focusColor = kGreyShade3Color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(height),
      width: getWidth(width),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: TextField(
        controller: controller,
        keyboardType: textInputType,
        focusNode: focusNode,
        obscureText: isObscure,
        readOnly: readOnly,
        onChanged: onChanged,
        inputFormatters: inputFormatters,
        onTap: onTap,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppStyles.greyTextStyle().copyWith(
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
            color: hintColor,
          ),
          filled: true,
          fillColor: focusNode != null
              ? focusNode!.hasFocus
                  ? focusColor
                  : fillColor
              : fillColor,
          suffixIcon: suffix,
          prefixIcon: prefix,
          suffix: suffixText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius,
            ),
            borderSide: BorderSide(
              color: borderColor,
              width: 0.8,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(
              color: focusBorderColor,
              width: 0.8,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius,
            ),
            borderSide: BorderSide(
              color: borderColor,
              width: 0.8,
            ),
          ),
        ),
        style: GoogleFonts.inter(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: kBlackShadeColor,
        ),
      ),
    );
  }
}
