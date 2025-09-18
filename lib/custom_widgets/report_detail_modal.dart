import 'package:flutter/material.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/models/report_model.dart';
import 'package:rental_app/screens/admin_end/home/controller/home_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ReportDetailModal extends StatelessWidget {
  final ReportModel product;
  final HomeController controller;

  const ReportDetailModal({super.key, required this.product, required this.controller});

  @override
  Widget build(BuildContext context) {
    
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 90.w,
        padding: EdgeInsets.all(getWidth(20)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: kPrimaryColor,
                  child: Icon(Icons.close, color: kWhiteColor, size: 15.sp,)),
              ),
            ),
            Text(
              "Report",
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 17.sp,
                fontWeight: FontWeight.w500
              )
            ),
            SizedBox(height: getHeight(10)),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                product.reason,
                style: AppStyles.interTextStyle().copyWith(color: Colors.white, fontSize: 14.sp),
              ),
            ),

            SizedBox(height: getHeight(10)),

            Text(
              "Reason",
               style: AppStyles.blackTextStyle().copyWith(
                fontSize: 15.sp,
              )
            ),
            SizedBox(height: getHeight(10)),
            TextField(
              controller: TextEditingController(text: product.detail),
              maxLines: 4,
              readOnly: true,
              decoration: InputDecoration(
                hintText: "Reason here...",
                filled: true,
                fillColor: kGreyShade1Color,
                hintStyle: TextStyle(color: Colors.grey.shade400),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: kGreyShade2Color
                  )
                ),
              ),
            ),
            SizedBox(height: getHeight(20)),

            CustomButton(
              height: 50,
              width: double.infinity,
              title: "Resolve",
              onTap: () async {
                 Map<String, dynamic> body = {
      "status": "resolved",
    };
    controller.updateReport(product.id, body);
                // if (selectedReason.value.isNotEmpty || reasonController.text.isNotEmpty) {
                //   Get.back(); 
                //   await controller.submitReport(
                //     productId: productId,
                //     reason: selectedReason.value,
                //     detail: reasonController.text,
                //   );
                // } else {
                //   showCustomSnackbar("Error", "Please select a reason or provide details.");
                // }
              },
            ),
          ],
        ),
      ),
    );
  }
}
