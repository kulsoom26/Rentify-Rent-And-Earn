import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_appbar.dart';
import 'package:rental_app/models/notification_model.dart';
import 'package:rental_app/screens/rentee_end/rentee_notifications/controller/rentee_notifications_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RenteeNotificationsScreen extends StatefulWidget {
  const RenteeNotificationsScreen({super.key});

  @override
  State<RenteeNotificationsScreen> createState() =>
      _RenteeNotificationsScreenState();
}

class _RenteeNotificationsScreenState extends State<RenteeNotificationsScreen> {
  final RenteeNotificationsController controller = Get.find();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Initial fetch
    controller.getNotifications();
    
    // Add listener for infinite scroll
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        // Trigger load more if not already fetching and pages remain
        if (!controller.isFetchingMore.value &&
            controller.currentPage <= controller.totalPages) {
          controller.getNotifications();
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
          title: 'Notifications',
          onBackButtonTap: () {
            Get.back();
          }),
      body: Column(
        children: [
          SizedBox(height: getHeight(12)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text(
                //   "Today",
                //   style: AppStyles.blackTextStyle().copyWith(
                //     fontSize: 16.sp,
                //     fontWeight: FontWeight.w400,
                //   ),
                // ),
                // GestureDetector(
                //   // onTap: () => controller.markAllAsRead(),
                //   child: Text(
                //     "Mark all as read",
                //     style: AppStyles.blackTextStyle().copyWith(
                //       fontSize: 16.sp,
                //       fontWeight: FontWeight.w400,
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          SizedBox(height: getHeight(16)),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.notifications.isEmpty) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  ),
                );
              } else if (controller.notifications.isEmpty) {
                return const Center(child: Text('No notifications'));
              } else {
                return ListView.builder(
                  controller: _scrollController,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(
                      horizontal: getWidth(6), vertical: getHeight(10)),
                  // Add an extra item for the loading indicator if fetching more
                  itemCount: controller.notifications.length +
                      (controller.isFetchingMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < controller.notifications.length) {
                      final notification = controller.notifications[index];
                      return _buildNotificationTile(notification);
                    } else {
                      // Display bottom loading indicator
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: getHeight(10)),
                        child: const Center(
                          child: CircularProgressIndicator(color: kPrimaryColor),
                        ),
                      );
                    }
                  },
                );
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(NotificationsModel notification) {
    String formattedTime = _formatTime(notification.time);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(10), vertical: getHeight(10)),
      decoration: const BoxDecoration(
        color:
            // notification.isNew ? kPrimaryColor.withOpacity(0.1) :
            kWhiteColor,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor:
                //notification.isNew
                //     ? kWhiteColor
                //    :
                kPrimaryColor.withOpacity(0.05),
            radius: 25,
            child: Image.asset(
              kShopIcon,
              //  notification.iconPath,
              height: getHeight(24),
              width: getWidth(24),
              color: Colors.purple,
            ),
          ),
          SizedBox(width: getWidth(9)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      notification.title,
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'SFProDisplay'),
                    ),
                    Text(
                      formattedTime,
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'SFProDisplay',
                          color: kPrimaryColor),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(2)),
                SizedBox(
                  width: getWidth(250),
                  child: Text(
                    notification.body,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(String time) {
    try {
      DateTime parsedTime = DateTime.parse(time).toLocal();
      return DateFormat.jm().format(parsedTime);
    } catch (e) {
      return time;
    }
  }
}
