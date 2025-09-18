import 'package:flutter/material.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

Future<void> showImageSourceDialog(BuildContext context,
    {bool isDrivingLicense = false,
    Function()? onTapCamera,
    Function()? onTapGallery}) async {
  showDialog(
    context: context,
    builder: (_) => Dialog(
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        width: getWidth(340),
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(22), vertical: getHeight(22)),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                    height: getHeight(16),
                    width: getWidth(16),
                    decoration: const BoxDecoration(
                      color: kBlackShadeColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                        child: Icon(Icons.close,
                            color: kWhiteColor, size: 15.sp))),
              ),
            ),
            SizedBox(height: getHeight(17)),
            Text('Upload From',
                style: AppStyles.greyTextStyle()
                    .copyWith(fontSize: 20.sp, color: kBlackShade2Color)),
            SizedBox(height: getHeight(12)),
            Text(
              'Please select a source of uploading',
              style:
                  AppStyles.greyTextStyle().copyWith(color: kGreyShade10Color),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: getHeight(32)),
            InkWell(
              onTap: onTapCamera,
              child: Center(
                child: Container(
                  height: getHeight(54),
                  width: getWidth(281),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                        colors: [kPrimaryColor, kSecondaryColor],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        kCamera1Icon,
                        height: getHeight(24),
                        width: getWidth(24),
                      ),
                      SizedBox(width: getWidth(10)),
                      Text(
                        'Camera',
                        textAlign: TextAlign.center,
                        style: AppStyles.whiteTextStyle()
                            .copyWith(fontSize: 16.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: getHeight(8)),
            InkWell(
              onTap: onTapGallery,
              child: Center(
                child: Container(
                  height: getHeight(54),
                  width: getWidth(281),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: kWhiteColor,
                    border: Border.all(color: kPrimaryColor, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        kGalleryIcon,
                        height: getHeight(24),
                        width: getWidth(24),
                      ),
                      SizedBox(width: getWidth(10)),
                      Text(
                        'Gallery',
                        textAlign: TextAlign.center,
                        style: AppStyles.whiteTextStyle()
                            .copyWith(fontSize: 16.sp, color: kPrimaryColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: getHeight(30)),
          ],
        ),
      ),
    ),
  );
}
