import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/custom_widgets/image_selection_dialog.dart';
import 'package:rental_app/screens/admin_end/personal_details/controller/verify_identity_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:rental_app/utils/app_styles.dart';

class VerifyIdentityScreen extends StatefulWidget {
  const VerifyIdentityScreen({super.key});

  @override
  State<VerifyIdentityScreen> createState() => _VerifyIdentityScreenState();
}

class _VerifyIdentityScreenState extends State<VerifyIdentityScreen> {
  final VerifyIdentityController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.arguments = Get.arguments;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'Verify Your Identity'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "For the security of our community, please upload a valid driver's license/ID Card and take a live picture.",
              style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
            ),
            SizedBox(height: getHeight(17)),
            Text('Upload Driving License/ID Card',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, color: kBlackShade1Color)),
            SizedBox(height: getHeight(12)),
            GestureDetector(
              onTap: () => showImageSourceDialog(
                context,
                isDrivingLicense: true,
                onTapCamera: () {
                  controller.pickImage(ImageSource.camera, true);
                  Get.back();
                },
                onTapGallery: () {
                  controller.pickImage(ImageSource.gallery, true);
                  Get.back();
                },
              ),
              child: Obx(() => Container(
                    height: getHeight(170),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: kGreyShade9Color),
                      image: controller.drivingLicenseImage.value != null
                          ? DecorationImage(
                              image: FileImage(
                                  controller.drivingLicenseImage.value!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: controller.drivingLicenseImage.value == null
                        ? Center(
                            child: Image.asset(kUploadIcon,
                                height: getHeight(18), width: getWidth(18)),
                          )
                        : null,
                  )),
            ),
            SizedBox(height: getHeight(16)),
            Text('Upload Live Picture',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, color: kBlackShade1Color)),
            SizedBox(height: getHeight(12)),
            GestureDetector(
              onTap: () => showImageSourceDialog(
                context,
                isDrivingLicense: false,
                onTapCamera: () {
                  controller.pickImage(ImageSource.camera, false);
                  Get.back();
                },
                onTapGallery: () {
                  controller.pickImage(ImageSource.gallery, false);
                  Get.back();
                },
              ),
              child: Obx(() => Container(
                    height: getHeight(170),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: kGreyShade9Color),
                      image: controller.livePictureImage.value != null
                          ? DecorationImage(
                              image:
                                  FileImage(controller.livePictureImage.value!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: controller.livePictureImage.value == null
                        ? Center(
                            child: Image.asset(kUploadIcon,
                                height: getHeight(18), width: getWidth(18)),
                          )
                        : null,
                  )),
            ),
            const Spacer(),
            Obx(() => controller.isUpdatingProfile.value
                ? const Center(
                    child: CircularProgressIndicator(
                      color: kPrimaryColor,
                    ),
                  )
                : CustomButton(
                    title: 'Next',
                    onTap: () {
                      controller.updateProfile();
                    },
                  )),
            SizedBox(height: getHeight(60)),
          ],
        ),
      ),
    );
  }
}
