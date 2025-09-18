class NotificationModel {
  final String title;
  final String description;
  final String time;
  final String iconPath;
  bool isNew;

  NotificationModel({
    required this.title,
    required this.description,
    required this.time,
    required this.iconPath,
    required this.isNew,
  });
}

class NotificationsModel {
  String id = "";
  String title = "";
  String body = "";
  String type = "request"; // Default type
  String time = "";
  String createdAt = "";
  String updatedAt = "";
  Map<String, dynamic> data = {}; // Allows any type of data
  String recipient = "";

  NotificationsModel.empty();

  NotificationsModel({
    required this.title,
    required this.body,
    required this.type,
    required this.time,
    required this.data,
    required this.recipient,
  });

  NotificationsModel copyWith({
    String? id,
    String? title,
    String? body,
    String? type,
    String? time,
    Map<String, dynamic>? data,
    String? recipient,
  }) {
    return NotificationsModel(
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      time: time ?? this.time,
      data: data ?? this.data,
      recipient: recipient ?? this.recipient,
    );
  }

  NotificationsModel.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? id;
    title = json["title"] ?? title;
    body = json["body"] ?? body;
    type = json["type"] ?? type;
    time = json["time"] ?? time;
    createdAt = json["createdAt"] ?? createdAt;
    updatedAt = json["updatedAt"] ?? updatedAt;
    data = json["data"] ?? data;
    recipient = json["recipient"] ?? recipient;
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "title": title,
      "body": body,
      "type": type,
      "time": time,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "data": data,
      "recipient": recipient,
    };
  }

  @override
  String toString() {
    return 'NotificationsModel{title: $title, body: $body, type: $type, time: $time, recipient: $recipient, data: $data}';
  }
}
