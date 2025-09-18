import 'package:flutter/material.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/controller/renter_bookings_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ReviewDialog2 extends StatefulWidget {
  final String renteeId;

  const ReviewDialog2({
    super.key,
    required this.renteeId,
  });

  @override
  _ReviewDialog2State createState() => _ReviewDialog2State();
}

class _ReviewDialog2State extends State<ReviewDialog2> {
  final RenterBookingsController _controller = Get.find();
  final TextEditingController _commentController = TextEditingController();
  double _rating = 0.0;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: kWhiteColor,
      shape:  RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: getWidth(20)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: SingleChildScrollView(
          child: SizedBox(
            width: getWidth(375),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(24)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.close,
                        size: 18.sp,
                      ),
                    ),
                    Text('Give a Review',
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 18.sp)),
                    SizedBox(width: getWidth(20))
                  ],
                ),
                SizedBox(height: getHeight(20)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      icon: Icon(
                        Icons.star,
                        color:
                            index < _rating ? kOrangeColor : kGreyShade22Color,
                        size: 24.sp,
                      ),
                      onPressed: () {
                        setState(() {
                          _rating = index + 1.0;
                        });
                      },
                    );
                  }),
                ),
                SizedBox(height: getHeight(20)),
                Text('Detail Review',
                    style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: kGreyShade21Color)),
                SizedBox(height: getHeight(8)),
                TextField(
                  controller: _commentController,
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
                  decoration: InputDecoration(
                    hintText: 'Write your review...',
                    hintStyle:
                        AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(color: kPrimaryColor)),
                  ),
                  maxLines: 5,
                ),
                SizedBox(height: getHeight(24)),
                SizedBox(height: getHeight(40)),
                Obx(() => _controller.isLoadingReview.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: kPrimaryColor,
                        ),
                      )
                    : CustomButton(
                        title: 'Submit',
                        onTap: () {
                          if (_commentController.text.isEmpty ||
                              _rating == 0.0) {
                            showCustomSnackbar(
                                'Error', 'Please fill all fields');
                            return;
                          } else {
                            _controller.addComment(body: {
                              "stars": _rating,
                              "recipientId": widget.renteeId,
                              "description": _commentController.text.trim(),
                            });
                          }
                        },
                      )),
                SizedBox(height: getHeight(40)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
