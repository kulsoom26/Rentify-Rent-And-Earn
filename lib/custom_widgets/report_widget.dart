import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:rental_app/custom_widgets/report_detail_modal.dart';
import 'package:rental_app/models/report_model.dart';
import 'package:rental_app/screens/admin_end/home/controller/home_controller.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/utils/app_colors.dart';

class ReportWidget extends StatelessWidget {
  final ReportModel product;
  final VoidCallback? onAccept;
  // final VoidCallback? onReject;
  final HomeController controller;

  const ReportWidget({
    super.key,
    required this.product,
    this.onAccept,
    required this.controller
    // this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    // HomeController controller = Get.put(HomeController());
    return Container(
      width: double.infinity,
      height: getHeight(165),
      margin: EdgeInsets.only(bottom: getHeight(5)),
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(20), vertical: getHeight(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: kPrimaryColor.withOpacity(0.05),
            blurRadius: 3.2,
            spreadRadius: 0,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: product.product.images.isNotEmpty
                    ? SizedBox(
                        height: 100,
                        width: 100,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CachedNetworkImage(
                            imageUrl: product.product.images.first,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) =>
                                const Center(
                              child: Icon(Icons.error,
                                  size: 70, color: Colors.red),
                            ),
                          ),
                        ))
                    : Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20)),
                        child: const Icon(Icons.image,
                            size: 70, color: Colors.grey),
                      ),
              ),
              SizedBox(width: getWidth(24)),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
          Text(product.product.name,
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp)),
              
             Text("Reporter Name: ${product.reporter.name}",
                  style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
               SizedBox(
                width: getWidth(160),
                 child: Text("Issue: ${product.detail}",
                 overflow: TextOverflow.ellipsis,
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
               ),
              Text("Status: ${product.status}",
                  style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp, color: kPrimaryColor)),
              
                ],
              ),
              InkWell(
                onTap: (){
                  controller.deleteProductByAdmin(product.product.id!);
                },
                child: CircleAvatar(radius: 15,backgroundColor: kPrimaryColor,child: Center(child: Icon(Icons.delete, color: kWhiteColor, size: 18.sp,),),))
            ],
          ),
          SizedBox(height: getHeight(10),),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              InkWell(
                onTap: () {
                  showDialog(
      context: context,
      builder: (context) => ReportDetailModal(product: product, controller: controller,),
    );
                },
                child: Container(
                  height: getHeight(31),
                  width: getWidth(131),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    gradient: const LinearGradient(
                        colors: [kPrimaryColor, kSecondaryColor],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter),
                  ),
                  child: Center(
                    child: Text(
                      'View Details',
                      textAlign: TextAlign.center,
                      style: AppStyles.interTextStyle()
                          .copyWith(fontSize: 14.sp, color: kWhiteColor),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                   Map<String, dynamic> body = {
      "status": "resolved",
    };
    controller.updateReport(product.id, body);
                },
                child: Container(
                  height: getHeight(31),
                  width: getWidth(131),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    gradient: const LinearGradient(
                        colors: [kPrimaryColor, kSecondaryColor],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter),
                  ),
                  child: Center(
                    child: Text(
                      'Resolve',
                      textAlign: TextAlign.center,
                      style: AppStyles.interTextStyle()
                          .copyWith(fontSize: 14.sp, color: kWhiteColor),
                    ),
                  ),
                ),
              )
            ]),
        ],
      ),
    );
  }
}
