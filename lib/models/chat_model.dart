import 'package:cloud_firestore/cloud_firestore.dart';

class Participant {
  final String userId;
  final String name;
  final String imageUrl;
  int unreadCount;

  Participant({
    required this.userId,
    required this.name,
    required this.imageUrl,
    this.unreadCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'imageUrl': imageUrl,
      'unreadCount': unreadCount,
    };
  }

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      userId: json['userId'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      unreadCount: json['unreadCount'] ?? 0,
    );
  }
}

class ChatModel {
  final String chatId;
  final List<Participant> participants;
  final String lastMessage;
  final DateTime lastMessageTime;
  final String lastMessageSenderId;
  final bool isBlocked;
  final String blockedBy;

  ChatModel({
    required this.chatId,
    required this.participants,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.lastMessageSenderId,
    this.isBlocked = false,
    this.blockedBy = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'chatId': chatId,
      'participants': participants.map((p) => p.toJson()).toList(),
      'lastMessage': {
        'message': lastMessage,
        'time': lastMessageTime.toIso8601String(),
        'id': lastMessageSenderId,
      },
      'isBlocked': isBlocked,
      'blockedBy': blockedBy,
    };
  }

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    final lastMessageData = json['lastMessage'] as Map<String, dynamic>;
    return ChatModel(
      chatId: json['chatId'],
      participants: (json['participants'] as List<dynamic>)
          .map((item) => Participant.fromJson(item))
          .toList(),
      lastMessage: lastMessageData['message'] ?? '',
      lastMessageTime: DateTime.parse(lastMessageData['time']),
      lastMessageSenderId: lastMessageData['id'] ?? '',
      isBlocked: json['isBlocked'] ?? false,
      blockedBy: json['blockedBy'] ?? '',
    );
  }

  Participant getOtherParticipant(String currentUserId) {
    return participants.firstWhere((p) => p.userId != currentUserId);
  }
}


class Message {
  final String id;
  final String senderId;
  final String text;
  final List<String> imageUrls;
  final DateTime timestamp;
  final bool isUploading;

  Message({
    required this.id,
    required this.senderId,
    required this.text,
    this.imageUrls = const [],
    required this.timestamp,
    this.isUploading = false,
  });

  factory Message.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Message(
      id: doc.id,
      senderId: data['senderId'] ?? '',
      text: data['text'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      isUploading: data['isUploading'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'text': text,
      'imageUrls': imageUrls,
      'timestamp': Timestamp.fromDate(timestamp),
      'isUploading': isUploading,
    };
  }
}
