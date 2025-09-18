import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/chat_model.dart';
import 'package:rental_app/screens/admin_end/chat/chat_utils.dart';
import 'package:rental_app/utils/image_picker_service.dart';
import 'package:rental_app/web_services/firebase_services.dart';
import 'package:rental_app/web_services/general_services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart' show rootBundle;
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart' as jwt;

class ChatDetailController extends GetxController {
  final FirebaseServices _firebaseService = FirebaseServices();
  final GeneralServices _service = GeneralServices();
  final ImagePickerService _imagePickerService = ImagePickerService();
  final messageController = TextEditingController();
  var messages = <Message>[].obs;
  var tempMessages = <Message>[].obs;
  final RxList<File> selectedImages = <File>[].obs;
  final picker = ImagePicker();
  var isSending = false.obs;
  var isLoading = false.obs;
  Stream<List<Message>>? messageStream;
  final RxList<String> notificationIds = <String>[].obs;
  String generateJwt(Map<String, dynamic> serviceAccount) {
    final String privateKeyPem = serviceAccount['private_key'];
    final String clientEmail = serviceAccount['client_email'];

    final token = jwt.JWT(
      {
        'iss': clientEmail,
        'scope': 'https://www.googleapis.com/auth/firebase.messaging',
        'aud': 'https://oauth2.googleapis.com/token',
        'iat': DateTime.now().millisecondsSinceEpoch ~/ 1000,
        'exp': (DateTime.now().millisecondsSinceEpoch ~/ 1000) + 3600,
      },
    );

    return token.sign(
      jwt.RSAPrivateKey(privateKeyPem),
      algorithm: jwt.JWTAlgorithm.RS256,
    );
  }

  Future<void> sendNotificationToMultiple({
    required List<String> fcmTokens,
    required String senderName,
    required String messageText,
  }) async {
    final String serviceAccountJson =
        await rootBundle.loadString('assets/rentify-4b4ab-523a4ec342f3.json');
    final Map<String, dynamic> serviceAccount = json.decode(serviceAccountJson);
    print("Loaded==================");
    final String projectId = serviceAccount['project_id'];
    final String privateKey = serviceAccount['private_key'];
    final String clientEmail = serviceAccount['client_email'];

    final response = await http.post(
      Uri.parse('https://oauth2.googleapis.com/token'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'grant_type': 'urn:ietf:params:oauth:grant-type:jwt-bearer',
        'assertion': generateJwt(serviceAccount),
      },
    );
    print(response);

    final String accessToken = json.decode(response.body)['access_token'];
    print(accessToken);
    for (String token in fcmTokens) {
      await http.post(
        Uri.parse(
            'https://fcm.googleapis.com/v1/projects/$projectId/messages:send'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: json.encode({
          'message': {
            'token': token,
            'notification': {
              'title': 'New Message',
              'body': messageText.isNotEmpty
                  ? '$senderName sent you a message: $messageText'
                  : '$senderName sent you a message: Attachment',
            },
            'data': {
              'sender': senderName,
            }
          }
        }),
      );
    }
  }

  Future<void> fetchNotificationIds(String id) async {
    try {
      final List<String>? ids = await _service.getNotificationIds(id);
      if (ids != null) {
        notificationIds.assignAll(ids);
      } else {
        notificationIds.clear();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch notification IDs");
    }
  }

  Future<void> pickImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      selectedImages.add(File(pickedFile.path));
    }
  }

  Future<void> pickImagesFromGallery() async {
    final pickedFiles = await picker.pickMultiImage();

    selectedImages.addAll(pickedFiles.map((e) => File(e.path)));
  }

  String? _chatId;

  void loadMessages(String userId1, String userId2) async {
    String chatId = ChatUtils.generateChatId(userId1, userId2);
    _chatId = ChatUtils.generateChatId(userId1, userId2);

    try {
      isLoading.value = true;
      DocumentSnapshot chatDoc = await _firebaseService.getChatDocument(chatId);

      if (chatDoc.exists) {
        messageStream = _firebaseService.getChatMessages(chatId);
        messageStream!.listen((newMessages) {
          messages.assignAll(newMessages);
        });
        // log(messages.toList().toString());
      }
    } catch (e) {
      showCustomSnackbar(
        'Error',
        'Failed to load messages. Please try again.',
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> clearChat() async {
    try {
      await _firebaseService.clearChat(_chatId!);
      showCustomSnackbar("Success", "Chat cleared successfully.");
    } catch (e) {
      showCustomSnackbar("Error", "Failed to clear chat: $e");
    }
  }

  Future<void> sendMessage({
    required String receiverId,
    required String receiverName,
    required String receiverImageUrl,
    required String senderId,
    required String senderName,
    required String senderImageUrl,
  }) async {
    if (messageController.text.isEmpty && selectedImages.isEmpty) {
      return;
    }

    final String messageText = messageController.text.trim();
    final List<File> imagesToSend = List.from(selectedImages);

    messageController.clear();
    selectedImages.clear();

    var tempMessage = Message(
      id: '',
      senderId: senderId,
      text: messageText,
      imageUrls: imagesToSend.map((file) => file.path).toList(),
      timestamp: DateTime.now(),
      isUploading: true,
    );
    tempMessages.add(tempMessage);

    try {
      isSending.value = true;
      List<String> imageUrls = [];

      for (File image in imagesToSend) {
        String imageUrl = await _imagePickerService.uploadImageToFirebase(
          image.path,
        );
        imageUrls.add(imageUrl);
      }

      String chatId = ChatUtils.generateChatId(senderId, receiverId);

      var message = Message(
        id: '',
        senderId: senderId,
        text: messageText,
        imageUrls: imageUrls,
        timestamp: DateTime.now(),
        isUploading: false,
      );

      var chatInfo = ChatModel(
        chatId: chatId,
        participants: [
          Participant(
            userId: senderId,
            name: senderName,
            imageUrl: senderImageUrl,
          ),
          Participant(
            userId: receiverId,
            name: receiverName,
            imageUrl: receiverImageUrl,
          ),
        ],
        lastMessage:
            message.text.isNotEmpty ? message.text : 'Sent an attachment',
        lastMessageTime: message.timestamp,
        lastMessageSenderId: message.senderId,
      );

      tempMessages.remove(tempMessage);
      await _firebaseService.sendMessageAndIncrementUnread(
          chatId, message, chatInfo, receiverId);

      loadMessages(senderId, receiverId);
      await sendNotificationToMultiple(
        fcmTokens: notificationIds,
        senderName: senderName,
        messageText: messageText,
      );
    } catch (e) {
      print('Failed to send message: $e');

      tempMessages.remove(tempMessage);
    } finally {
      isSending.value = false;
    }
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
  }

  void resetUnreadCount(String senderId, String receiverId) async {
    String chatId = ChatUtils.generateChatId(senderId, receiverId);
    try {
      await _firebaseService.updateUnreadCountBasedOnLastMessage(
        senderId,
        chatId,
      );
    } catch (e) {
      print('Failed to pick images: $e');
    }
  }

  final blockedUsers = <String>{}.obs;

  Future<void> fetchChatBlockStatus(
      String senderId, String receiverId, bool isAdmin) async {
    final chatId = isAdmin
        ? ChatUtils.generateChatId('admin', receiverId)
        : ChatUtils.generateChatId(senderId, receiverId);

    final doc =
        await FirebaseFirestore.instance.collection('chats').doc(chatId).get();

    if (doc.exists) {
      final data = doc.data()!;
      final blocked = data['isBlocked'] == true;
      final blockedBy = data['blockedBy'];

      isBlockedByOther.value = blocked && blockedBy != senderId;
      if (blocked && blockedBy == senderId) {
        blockedUsers.add(receiverId);
      } else {
        blockedUsers.remove(receiverId);
      }
    }
  }

  Future<void> blockUser(String senderId, String receiverId, bool isAdmin) async {
  try {
    final chatId = isAdmin
        ? ChatUtils.generateChatId('admin', receiverId)
        : ChatUtils.generateChatId(senderId, receiverId);

    final doc = await FirebaseFirestore.instance.collection('chats').doc(chatId).get();

    if (doc.exists && doc.data()?['isBlocked'] == true) {
      showCustomSnackbar("Notice", "This chat is already blocked.");
      return;
    }
    if(doc.exists){
      await FirebaseFirestore.instance.collection('chats').doc(chatId).update({
      'isBlocked': true,
      'blockedBy': senderId,
    });

    blockedUsers.add(receiverId);
    showCustomSnackbar("Success", "User blocked.");
    } else{
      showCustomSnackbar("Error", "No chat found to be blocked. Please initiate the chat before blocking!");
    }

    
  } catch (e) {
    showCustomSnackbar("Error", "No chat found to be blocked. Please initiate the chat before blocking!");
    print("Block error: $e");
  }
}


  Future<void> unblockUser(String senderId, String receiverId, bool isAdmin) async {
  try {
    final chatId = isAdmin
        ? ChatUtils.generateChatId('admin', receiverId)
        : ChatUtils.generateChatId(senderId, receiverId);

    final doc = await FirebaseFirestore.instance.collection('chats').doc(chatId).get();
    final data = doc.data();

    if (doc.exists && data?['blockedBy'] != senderId) {
      showCustomSnackbar("Permission Denied", "You can't unblock. This user blocked you.");
      return;
    }

    await FirebaseFirestore.instance.collection('chats').doc(chatId).update({
      'isBlocked': false,
      'blockedBy': FieldValue.delete(),
    });

    blockedUsers.remove(receiverId);
    showCustomSnackbar("Success", "User unblocked.");
  } catch (e) {
    showCustomSnackbar("Error", "Failed to unblock user.");
    print("Unblock error: $e");
  }
}


  bool isUserBlocked(String receiverId, String senderId) {
  return blockedUsers.contains(receiverId) || blockedUsers.contains(senderId);
}


  final RxBool isBlockedByOther = false.obs;
  StreamSubscription<DocumentSnapshot>? chatBlockSubscription;

void listenToChatBlockStatus(String senderId, String receiverId, bool isAdmin) {
  final chatId = isAdmin
      ? ChatUtils.generateChatId('admin', receiverId)
      : ChatUtils.generateChatId(senderId, receiverId);

  chatBlockSubscription?.cancel(); 

  chatBlockSubscription = FirebaseFirestore.instance
      .collection('chats')
      .doc(chatId)
      .snapshots()
      .listen((doc) {
    if (doc.exists) {
      final data = doc.data()!;
      final blocked = data['isBlocked'] == true;
      final blockedBy = data['blockedBy'];

      isBlockedByOther.value = blocked && blockedBy != senderId;

      if (blocked && blockedBy == senderId) {
        blockedUsers.add(receiverId);
      } else {
        blockedUsers.remove(receiverId);
      }
    } else{
      return;
    }
  });
}
@override
void onClose() {
  chatBlockSubscription?.cancel();
  super.onClose();
}

  
}
