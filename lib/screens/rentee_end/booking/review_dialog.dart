import 'package:flutter/material.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/screens/rentee_end/booking/controller/booking_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ReviewDialog extends StatefulWidget {
  final String renterId;

  const ReviewDialog({
    super.key,
    required this.renterId,
  });

  @override
  _ReviewDialogState createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  final BookingController _controller = Get.find();
  final TextEditingController _commentController = TextEditingController();
  double _rating = 0.0;
  // List<String> _imageUrls = [];

  // Future<void> _pickImages() async {
  //   final ImagePicker picker = ImagePicker();
  //   final List<XFile> pickedFiles = await picker.pickMultiImage();
  //   if (pickedFiles.isNotEmpty) {
  //     setState(() {
  //       _imageUrls.addAll(pickedFiles.map((file) => file.path));
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
      child: Dialog(
        backgroundColor: kWhiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16)
        ),
        insetPadding: EdgeInsets.zero,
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
                  // GestureDetector(
                  //   onTap: _pickImages,
                  //   child: SizedBox(
                  //     height: getHeight(86),
                  //     child: ListView.builder(
                  //       scrollDirection: Axis.horizontal,
                  //       itemCount: _imageUrls.length + 1,
                  //       itemBuilder: (context, index) {
                  //         if (index < _imageUrls.length) {
                  //           return Padding(
                  //             padding: EdgeInsets.only(right: getWidth(12)),
                  //             child: ClipRRect(
                  //               borderRadius: BorderRadius.circular(12),
                  //               child: Image.file(
                  //                 File(_imageUrls[index]),
                  //                 width: getWidth(96),
                  //                 height: getHeight(86),
                  //                 fit: BoxFit.cover,
                  //               ),
                  //             ),
                  //           );
                  //         } else {
                  //           return Container(
                  //             width: getWidth(96),
                  //             height: getHeight(86),
                  //             decoration: BoxDecoration(
                  //               color: kGreyShade23Color,
                  //               border: Border.all(color: kGreyShade22Color),
                  //               borderRadius: BorderRadius.circular(12),
                  //             ),
                  //             child: Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 Icon(
                  //                   Icons.camera_alt,
                  //                   color: kPrimaryColor,
                  //                 ),
                  //                 SizedBox(height: getHeight(8)),
                  //                 Text('Add Photo',
                  //                     style: AppStyles.blackTextStyle().copyWith(
                  //                         fontSize: 14.sp,
                  //                         fontWeight: FontWeight.w400)),
                  //               ],
                  //             ),
                  //           );
                  //         }
                  //       },
                  //     ),
                  //   ),
                  // ),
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
                                "recipientId": widget.renterId,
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
      ),
    );
  }
}
