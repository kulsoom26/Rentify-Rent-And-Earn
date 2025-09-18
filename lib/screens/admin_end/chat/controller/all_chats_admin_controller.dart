import 'package:get/get.dart';
import 'package:rental_app/models/chat_model.dart';

import 'package:rental_app/web_services/firebase_services.dart';

class AllChatsAdminController extends GetxController {
  final FirebaseServices _firebaseService = FirebaseServices();
  var chats = <ChatModel>[].obs;
  var filteredChats = <ChatModel>[].obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = "".obs;
  Stream<List<ChatModel>>? chatsStream;
  // final RenteeHomeController controller = Get.find();

  void loadChats() async {
    isLoading(true);
    try {
      chatsStream = _firebaseService.getChatsForUser("admin");
      chatsStream!.listen((chatRooms) {
        chats.value = chatRooms;
        filteredChats.assignAll(chats);
        isLoading(false);
      });
    } catch (e) {
      isError.value = true;
      errorMessage.value = e.toString();
    }
  }

  void filterChats(String query) {
    if (query.isEmpty) {
      filteredChats.assignAll(chats);
    } else {
      filteredChats.assignAll(chats.where((chat) {
        final otherMember = chat.participants.firstWhere(
          (member) => member.userId != "admin",
        );
        return otherMember.name.toLowerCase().contains(query.toLowerCase());
      }).toList());
    }
  }
}
