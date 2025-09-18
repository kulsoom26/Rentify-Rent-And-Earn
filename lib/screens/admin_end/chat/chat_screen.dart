import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/screens/admin_end/chat/controller/chat_detail_controller.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/controller/rentee_home_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../models/chat_model.dart';

class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final ChatDetailController controller = Get.find();
  final RenteeHomeController homeController = Get.find();
  late Map<String, dynamic> arguments;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    arguments = Get.arguments;
    if (arguments['isAdmin'] != null && arguments['isAdmin'] == true) {
      controller.loadMessages(arguments['id'], "admin");
      controller.resetUnreadCount("admin", arguments['id']);
      controller.fetchNotificationIds(arguments['id']);
      controller.messages.listen((_) {
        _scrollToBottom();
      });
      controller.listenToChatBlockStatus(
          "admin", arguments['id'], arguments['isAdmin']);
    } else {
      controller.loadMessages(
          arguments['id'], homeController.user.value!.userId);
      controller.resetUnreadCount(
          homeController.user.value!.userId, arguments['id']);
      controller.fetchNotificationIds(arguments['id']);
      controller.messages.listen((_) {
        _scrollToBottom();
      });
      controller.listenToChatBlockStatus(
          homeController.user.value!.userId, arguments['id'], false);
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBgColor,
        surfaceTintColor: kBgColor,
        titleSpacing: getWidth(0),
        leadingWidth: getHeight(50),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage:
                  arguments['imageUrl'] == "" || arguments['imageUrl'] == null
                      ? AssetImage(kUser1Icon)
                      : NetworkImage(arguments['imageUrl']),
              radius: 20,
            ),
            SizedBox(width: getWidth(10)),
            Text(
              arguments['name'] ?? "Unknown",
              style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SFProDisplay',
                  fontStyle: FontStyle.italic),
            ),
          ],
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(16)),
          child: InkWell(
              onTap: () {
                Get.back();
              },
              child: Icon(Icons.arrow_back_ios,
                  color: kBlackShadeColor, size: 18.sp)),
        ),
        elevation: 0,
        actions: [
          Theme(
            data: Theme.of(context).copyWith(
              popupMenuTheme: PopupMenuThemeData(
                color: kGreyShade1Color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            child: PopupMenuButton<int>(
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                onSelected: (value) async {
                  if (value == 0) {
                    await controller.clearChat();
                  } else if (value == 1) {
                    Get.toNamed(kCustomerSupportScreenRoute);
                  } else if (value == 2) {
                    final currentUserId = homeController.user.value!.userId;
                    final receiverId = arguments['id'];
                    final isAdmin = arguments['isAdmin'] == true;

                    final isCurrentlyBlocked =
                        controller.isUserBlocked(receiverId,currentUserId);

                    if (isCurrentlyBlocked) {
                      await controller.unblockUser(
                          currentUserId, receiverId, isAdmin);
                      controller.listenToChatBlockStatus(
                          currentUserId, receiverId, isAdmin);
                    } else {
                      await controller.blockUser(
                          currentUserId, receiverId, isAdmin);
                      controller.listenToChatBlockStatus(
                          currentUserId, receiverId, isAdmin);
                    }
                  }
                },
                icon: Image.asset(
                  kMenuIcon,
                  height: getHeight(24),
                  width: getWidth(24),
                ),
                itemBuilder: (context) {
                  final currentUserId = homeController.user.value!.userId;
                  final receiverId = arguments['id'];
                  final isBlocked = controller.isUserBlocked(receiverId,currentUserId);
                  final isBlockedByOtherUser =
                      controller.isBlockedByOther.value;

                  List<PopupMenuEntry<int>> items = [
                    PopupMenuItem<int>(
                      value: 0,
                      child: Text("Clear Chat", style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                          fontStyle: FontStyle.italic,
                        ),),
                    ),
                    PopupMenuItem<int>(
                      value: 1,
                      child: Text("Support", style:  AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                          fontStyle: FontStyle.italic,
                        ),),
                    ),
                  ];

                  if (!isBlockedByOtherUser && isBlocked) {
                    items.add(
                      PopupMenuItem<int>(
                        value: 2,
                        child: Text("Unblock",  style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                          fontStyle: FontStyle.italic,
                        ),),
                      ),
                    );
                  } else if (!isBlockedByOtherUser && !isBlocked) {
               
                    items.add(
                      PopupMenuItem<int>(
                        value: 2,
                        child: Text("Block", style:  AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'SFProDisplay',
                          fontStyle: FontStyle.italic,
                        ),),
                      ),
                    );
                  }

                  return items;
                }),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              var allMessages = [
                ...controller.tempMessages,
                ...controller.messages
              ];
              return allMessages.isEmpty
                  ? Center(
                      child: Text(
                        'No messages',
                        style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      reverse: true,
                      padding: EdgeInsets.symmetric(vertical: getHeight(20)),
                      itemCount: allMessages.length,
                      itemBuilder: (context, index) {
                        return _buildMessageBubble(allMessages[index]);
                      },
                    );
            }),
          ),
          _buildMessageInput(context),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message) {
    bool isSentByUser = message.senderId == homeController.user.value!.userId;

    print(message.toJson());
    return Align(
      alignment: isSentByUser
          ? Alignment.centerRight
          : message.senderId == 'admin'
              ? Alignment.centerRight
              : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical: getHeight(15), horizontal: getWidth(14)),
        child: Row(
          mainAxisAlignment: isSentByUser
              ? MainAxisAlignment.end
              : message.senderId == 'admin'
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (isSentByUser || message.senderId == 'admin') ...[
              Column(
                children: [
                  SizedBox(height: getHeight(4)),
                  Text(
                    DateFormat('h:mm a').format(message.timestamp),
                    style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'SFProDisplay'),
                  ),
                ],
              ),
              SizedBox(width: getWidth(8))
            ],
            Column(
              crossAxisAlignment: isSentByUser
                  ? CrossAxisAlignment.end
                  : message.senderId == 'admin'
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: getWidth(100),
                    maxWidth: getWidth(280),
                  ),
                  child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors:
                                (!isSentByUser && message.senderId != 'admin')
                                    ? [kPrimaryColor, kSecondaryColor]
                                    : [kGreyShade15Color, kGreyShade15Color],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter),
                        border: Border.all(
                            color:
                                (!isSentByUser && message.senderId != 'admin')
                                    ? Colors.transparent
                                    : kGreyShade2Color,
                            width: 0.5),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(10),
                          topRight: const Radius.circular(10),
                          bottomLeft: Radius.circular(
                              (isSentByUser || message.senderId == 'admin')
                                  ? 10
                                  : 0),
                          bottomRight: Radius.circular(
                              (isSentByUser || message.senderId == 'admin')
                                  ? 0
                                  : 10),
                        ),
                      ),
                      child: _buildMessageContent(message, isSentByUser)),
                ),
              ],
            ),
            if (!isSentByUser && message.senderId != 'admin') ...[
              SizedBox(width: getWidth(8)),
              Text(
                DateFormat('h:mm a').format(message.timestamp),
                style: AppStyles.greyTextStyle().copyWith(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'SFProDisplay'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMessageContent(Message message, bool isSentByUser) {
    return message.imageUrls.isNotEmpty
        ? SizedBox(
            height: getHeight(120),
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: message.imageUrls.length,
              itemBuilder: (context, index) {
                return message.isUploading
                    ? Stack(
                        children: [
                          Image.file(
                            File(message.imageUrls[index]),
                            height: getHeight(120),
                            width: getWidth(100),
                          ),
                          Positioned.fill(
                            child: Container(
                              color: Colors.black.withOpacity(0.5),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: kWhiteColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Image.network(
                        message.imageUrls[index],
                        height: getHeight(120),
                        width: getWidth(100),
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return Center(
                            child: CircularProgressIndicator(
                              color:
                                  (isSentByUser || message.senderId == 'admin')
                                      ? kPrimaryColor
                                      : kWhiteColor,
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      (loadingProgress.expectedTotalBytes ?? 1)
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.error, color: Colors.red),
                          );
                        },
                      );
              },
            ),
          )
        : Text(
            message.text,
            style: AppStyles.blackTextStyle().copyWith(
                fontSize: 16.sp,
                fontFamily: 'SFProDisplay',
                fontWeight: FontWeight.w400,
                color: (!isSentByUser && message.senderId != 'admin')
                    ? kWhiteColor
                    : kBlackShadeColor),
          );
  }

  Widget _buildMessageInput(BuildContext context) {
    final receiverId = arguments['id'];

    return Obx(() {
      final bool isUserBlockedByCurrent =
          controller.isUserBlocked(receiverId,homeController.user.value!.userId);
      final bool isCurrentUserBlocked = controller.isBlockedByOther.value;

      if (isCurrentUserBlocked) {
        return Container(
          padding: EdgeInsets.all(getHeight(16)),
          alignment: Alignment.center,
          color: kWhiteColor,
          child: Text(
            "You have been blocked by this user.",
            style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
          ),
        );
      }

      if (isUserBlockedByCurrent) {
        return Container(
          padding: EdgeInsets.all(getHeight(16)),
          alignment: Alignment.center,
          color: kWhiteColor,
          child: Column(
            children: [
              Text(
                "You have blocked this user.",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
              ),
              SizedBox(height: getHeight(10)),
              Text("Unblock to chat",
                  style: TextStyle(color: Colors.white, fontSize: 14.sp))
            ],
          ),
        );
      }

      // 👇 Your normal input UI when there's no block
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image preview
          if (controller.selectedImages.isNotEmpty)
            Container(
              height: getHeight(90),
              margin: EdgeInsets.symmetric(vertical: getHeight(8)),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.selectedImages.length,
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: getWidth(6)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.file(
                            controller.selectedImages[index],
                            width: getWidth(80),
                            height: getHeight(80),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: getHeight(2),
                        right: getWidth(9),
                        child: GestureDetector(
                          onTap: () => controller.removeImage(index),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red,
                            ),
                            child: Icon(
                              Icons.close,
                              size: 15.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          // Message input
          Container(
            height: getHeight(85),
            color: kWhiteColor,
            padding: EdgeInsets.symmetric(horizontal: getWidth(19)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => _showImageSourceDialog(context),
                  child: Image.asset(
                    kAddCircleIcon,
                    height: getHeight(24),
                    width: getWidth(24),
                  ),
                ),
                SizedBox(
                  width: getWidth(260),
                  child: TextField(
                    controller: controller.messageController,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    maxLines: 10,
                    minLines: 1,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: kBlackShadeColor),
                    decoration: InputDecoration(
                      hintText: 'Type something',
                      hintStyle: AppStyles.greyTextStyle().copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'SFProDisplay',
                      ),
                      fillColor: kGreyShade1Color,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: kGreyShade2Color, width: 0.8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: kGreyShade2Color, width: 0.8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: kGreyShade2Color, width: 0.8),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (arguments['isAdmin'] == true) {
                      controller.sendMessage(
                        receiverId: arguments['id'],
                        receiverName: arguments['name'],
                        receiverImageUrl: arguments['imageUrl'],
                        senderId: "admin",
                        senderName: "Customer Support",
                        senderImageUrl: "",
                      );
                    } else {
                      controller.sendMessage(
                        receiverId: arguments['id'],
                        receiverName: arguments['name'],
                        receiverImageUrl: arguments['imageUrl'],
                        senderId: homeController.user.value!.userId,
                        senderName: homeController.user.value!.name,
                        senderImageUrl: homeController.user.value!.profilePic,
                      );
                    }
                  },
                  child: Obx(() => Icon(
                        Icons.send,
                        color: controller.isSending.value
                            ? kGreyColor.withOpacity(0.2)
                            : kGreyColor,
                      )),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  void _showImageSourceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
            insetPadding: EdgeInsets.zero,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            backgroundColor: kGreyShade1Color,
            child: Container(
              width: getWidth(329),
              padding: EdgeInsets.symmetric(
                  horizontal: getWidth(13), vertical: getHeight(24)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context);
                      controller.pickImageFromCamera();
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: getHeight(48),
                          width: getWidth(48),
                          decoration: const BoxDecoration(
                              color: kPrimaryColor, shape: BoxShape.circle),
                          child: Center(
                            child: Image.asset(kCamera1Icon,
                                height: getHeight(18), width: getWidth(18)),
                          ),
                        ),
                        SizedBox(height: getHeight(4)),
                        Text(
                          "Camera",
                          style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 13.sp, fontFamily: 'SFProDisplay'),
                        ),
                      ],
                    ),
                  ),
                  SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context);
                      controller.pickImagesFromGallery();
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: getHeight(48),
                          width: getWidth(48),
                          decoration: const BoxDecoration(
                              color: kPrimaryColor, shape: BoxShape.circle),
                          child: Center(
                            child: Image.asset(
                              kGalleryIcon,
                              height: getHeight(18),
                              width: getWidth(18),
                              color: kWhiteColor,
                            ),
                          ),
                        ),
                        SizedBox(height: getHeight(4)),
                        Text(
                          "Gallery",
                          style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 13.sp, fontFamily: 'SFProDisplay'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ));
      },
    );
  }
}
