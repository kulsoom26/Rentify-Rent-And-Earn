import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rental_app/custom_widgets/custom_textfield.dart';
import 'package:rental_app/models/chat_model.dart';
import 'package:rental_app/screens/admin_end/chat/controller/all_chats_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_images.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

class AllChatsScreen extends StatefulWidget {
  const AllChatsScreen({super.key});

  @override
  State<AllChatsScreen> createState() => _AllChatsScreenState();
}

class _AllChatsScreenState extends State<AllChatsScreen> {
  final AllChatsController controller = Get.find();

  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.controller.user.value != null) {
        controller.loadChats(controller.controller.user.value!.userId);
      } else {
        ever(controller.controller.user, (user) {
          if (user != null) {
            controller.loadChats(user.userId);
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: RefreshIndicator(
      onRefresh: () async {
        controller.loadChats(controller.controller.user.value!.userId);
      },
      child: Obx(
        () => controller.controller.user.value == null
            ? const Center(
                child: CircularProgressIndicator(
                  color: kPrimaryColor,
                ),
              )
            : Column(
                children: [
                  SizedBox(height: getHeight(60)),
                  _buildSearchBar(context),
                  SizedBox(height: getHeight(26)),
                  Obx(() {
                    if (controller.isLoading.value) {
                      return ListView.builder(
                        itemCount: 4,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(7),
                                  vertical: getHeight(8)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                      backgroundColor: Colors.grey[300],
                                      radius: 25),
                                  SizedBox(width: getWidth(8)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: getHeight(12),
                                          width: getWidth(150),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[300],
                                          ),
                                        ),
                                        SizedBox(height: getHeight(5)),
                                        Container(
                                          height: getHeight(20),
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[300],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    } else if (controller.isError.value) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.errorMessage.value,
                              style: AppStyles.blackTextStyle().copyWith(
                                  fontSize: 16.sp, fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: getHeight(10)),
                            IconButton(
                              onPressed: () {
                                controller.loadChats(
                                    controller.controller.user.value!.userId);
                              },
                              icon: const Icon(Icons.replay_outlined),
                            ),
                          ],
                        ),
                      );
                    } else if (controller.filteredChats.isEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(
                            "No chats",
                            style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 16.sp, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }
                    return _buildChatList();
                  }),
                  SizedBox(height: getHeight(20)),
                ],
              ),
      ),
    ));
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: CustomTextField(
        height: 48,
        hintColor: kGreyColor,
        fillColor: kGreyShade1Color,
        borderColor: kGreyShade1Color,
        borderRadius: 8,
        prefix: Icon(
          Icons.search,
          color: kGreyShade7Color.withOpacity(0.7),
        ),
        onChanged: (String value) {
          controller.filterChats(value);
        },
        hintText: 'Search messages',
        controller: TextEditingController(),
      ),
    );
  }

  Widget _buildChatList() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Obx(() {
          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: getHeight(10)),
            itemCount: controller.filteredChats.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final chat = controller.filteredChats[index];
              return _buildGroupItem(chat);
            },
          );
        }),
      ),
    );
  }

  Widget _buildGroupItem(ChatModel chat) {
    final lastMessageDisplay =
        chat.lastMessageSenderId == controller.controller.user.value!.userId
            ? 'You: ${chat.lastMessage}'
            : chat.lastMessage;
    var otherParticipant =
        chat.getOtherParticipant(controller.controller.user.value!.userId);
    var currentUserParticipant = chat.participants.firstWhere(
      (p) => p.userId == controller.controller.user.value!.userId,
    );

    final DateTime messageTime = chat.lastMessageTime;
    String formattedTime;

    if (DateFormat('yMd').format(messageTime) ==
        DateFormat('yMd').format(DateTime.now())) {
      formattedTime = DateFormat('h:mm a').format(messageTime);
    } else {
      formattedTime = DateFormat('MM/dd/yyyy').format(messageTime);
    }

    return InkWell(
        onTap: () {
          Get.toNamed(kChatDetailScreenRoute, arguments: {
            'id': otherParticipant.userId,
            'name': otherParticipant.name,
            'imageUrl': otherParticipant.imageUrl,
          });
        },
        child: Container(
          height: getHeight(76),
          margin: EdgeInsets.only(bottom: getHeight(24)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: otherParticipant.imageUrl == ""
                    ? AssetImage(kUser1Icon)
                    : NetworkImage(otherParticipant.imageUrl),
                radius: 25,
              ),
              SizedBox(width: getWidth(16)),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(otherParticipant.name,
                        style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SFProDisplay',
                            fontStyle: FontStyle.italic)),
                    SizedBox(height: getHeight(5)),
                    Text(lastMessageDisplay,
                        style: AppStyles.greyTextStyle().copyWith(
                          fontSize: 14.sp,
                          fontFamily: 'SFProDisplay',
                        )),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(formattedTime,
                      style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 13.sp,
                        fontFamily: 'SFProDisplay',
                      )),
                  SizedBox(height: getHeight(5)),
                  currentUserParticipant.unreadCount > 0
                      ? Container(
                          height: getHeight(20),
                          width: getWidth(20),
                          decoration: const BoxDecoration(
                              color: kPrimaryColor, shape: BoxShape.circle),
                          child: Center(
                            child: Text(
                                currentUserParticipant.unreadCount.toString(),
                                style: AppStyles.whiteTextStyle().copyWith(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'SFProDisplay',
                                    fontStyle: FontStyle.italic)),
                          ),
                        )
                      : const SizedBox.shrink(),
                  //     : chat.chatMessages.any((msg) => !msg.isRead)
                  //         ? Image.asset(
                  //             kTickIcon,
                  //             height: getHeight(16),
                  //             width: getWidth(16),
                  //           )
                  //         : Image.asset(kDoubleTickIcon,
                  //             height: getHeight(16), width: getWidth(16)),
                ],
              )
            ],
          ),
        ));
  }
}
