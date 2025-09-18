class SupportModel {
  String id;
  String title;
  String description;
  List<String> images;
  String customerId; 
  DateTime createdAt;
  DateTime updatedAt;

  SupportModel({
    required this.id,
    required this.title,
    this.description = '',
    this.images = const [],
    required this.customerId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SupportModel.fromJson(Map<String, dynamic> json) {
    return SupportModel(
      id: json['_id'],
      title: json['title'],
      description: json['description'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      customerId: json['customer'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'images': images,
      'customer': customerId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
  SupportModel copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? images,
    String? customerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SupportModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      images: images ?? this.images,
      customerId: customerId ?? this.customerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'SupportModel{id: $id, title: $title, description: $description, images: $images, customerId: $customerId, createdAt: $createdAt, updatedAt: $updatedAt}';
  }
}