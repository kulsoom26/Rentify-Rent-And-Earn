import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rental_app/models/chat_model.dart';

class FirebaseServices {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<DocumentSnapshot> getChatDocument(String chatId) async {
    return await _firestore.collection('chats').doc(chatId).get();
  }

  Future<void> clearChat(String chatId) async {
  try {
    final chatRef = _firestore.collection('chats').doc(chatId);

    final messagesRef = chatRef.collection('messages');

    final messagesSnapshot = await messagesRef.get();

    final batch = _firestore.batch();
    for (var msgDoc in messagesSnapshot.docs) {
      batch.delete(msgDoc.reference);
    }

    final chatSnapshot = await chatRef.get();
    if (chatSnapshot.exists) {
      final Map<String, dynamic> chatData =
          chatSnapshot.data() as Map<String, dynamic>;

      // final Map<String, dynamic> emptyLastMessage = {
      //   'message': '',
      //   'time': '',
      //   'id': '',
      // };

      List<dynamic> participants = chatData['participants'] ?? [];
      for (var participant in participants) {
        participant['unreadCount'] = 0;
      }

      batch.update(chatRef, {
        // 'lastMessage': emptyLastMessage,
        'participants': participants,
      });
    }
    await batch.commit();
  } catch (e) {
    throw 'Failed to clear chat: $e';
  }
}


  Stream<List<Message>> getChatMessages(String chatId) {
    try {
      return _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .snapshots()
          .map((snapshot) =>
              snapshot.docs.map((doc) => Message.fromFirestore(doc)).toList());
    } catch (e) {
      throw 'Failed to fetch chat messages: $e';
    }
  }

  Future<void> sendMessageAndIncrementUnread(String chatId, Message message,
      ChatModel chatInfo, String receiverId) async {
    try {
      DocumentReference chatRef = _firestore.collection('chats').doc(chatId);

      await _firestore.runTransaction((transaction) async {
        DocumentSnapshot chatSnapshot = await transaction.get(chatRef);

        if (!chatSnapshot.exists) {
          transaction.set(chatRef, chatInfo.toJson());
        }

        DocumentReference messageRef = chatRef.collection('messages').doc();
        transaction.set(messageRef, {
          'senderId': message.senderId,
          'text': message.text,
          'imageUrls': message.imageUrls,
          'timestamp': message.timestamp,
        });

        Map<String, dynamic> updates = {
          'lastMessage': {
            'message':
                message.text.isNotEmpty ? message.text : 'Sent an attachment',
            'time': message.timestamp.toIso8601String(),
            'id': message.senderId,
          },
        };

        if (chatSnapshot.exists) {
          List<dynamic> participants =
              (chatSnapshot.data() as Map<String, dynamic>)['participants'];
          List<dynamic> updatedParticipants = participants.map((participant) {
            if (participant['userId'] == receiverId) {
              int currentCount = participant['unreadCount'] ?? 0;
              participant['unreadCount'] = currentCount + 1;
            }
            return participant;
          }).toList();

          updates['participants'] = updatedParticipants;
        }

        transaction.update(chatRef, updates);
      });
    } catch (e) {
      throw Exception('Failed to send message and update unread count: $e');
    }
  }

  Future<void> updateUnreadCountBasedOnLastMessage(
      String userId, String chatId) async {
    try {
      var chatRef = _firestore.collection('chats').doc(chatId);
      return _firestore.runTransaction((transaction) async {
        var chatSnapshot = await transaction.get(chatRef);
        if (chatSnapshot.exists) {
          var data = chatSnapshot.data();
          var lastMessageSenderId = data?['lastMessageSenderId'];
          List<dynamic> participants = data?['participants'];
          var updatedParticipants = participants.map((participant) {
            if (participant['userId'] != lastMessageSenderId &&
                participant['userId'] == userId) {
              participant['unreadCount'] = 0;
            }
            return participant;
          }).toList();
          transaction.update(chatRef, {'participants': updatedParticipants});
        }
      });
    } catch (e) {
      throw 'Failed to update count: $e';
    }
  }

  Stream<List<ChatModel>> getChatsForUser(String userId) {
    try {
      CollectionReference chatsRef = _firestore.collection('chats');

      Stream<QuerySnapshot> stream = chatsRef.snapshots();

      return stream.map((snapshot) {
        return snapshot.docs
            .map((doc) {
              final chat =
                  ChatModel.fromJson(doc.data() as Map<String, dynamic>);

              bool isParticipant =
                  chat.participants.any((p) => p.userId == userId);
              return isParticipant ? chat : null;
            })
            .whereType<ChatModel>()
            .toList()
          ..sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
      });
    } catch (e) {
      throw 'Failed to fetch chats: $e';
    }
  }
}
