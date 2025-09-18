class CommentModel {
  final String? id;
  final String userName;
  final String userImage;
  final double rating;
  final String comment;

  CommentModel.empty()
      : id = "",
        userName = "",
        userImage = "",
        rating = 0.0,
        comment = "";

  CommentModel({
    this.id,
    required this.userName,
    required this.userImage,
    required this.rating,
    required this.comment,
  });

  CommentModel copyWith({
    String? id,
    String? userName,
    String? userImage,
    double? rating,
    String? comment,
  }) {
    return CommentModel(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
    );
  }

  // From JSON constructor
  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json["_id"] ?? json["id"],
      userName: json['reviewer']["name"] ?? "",
      userImage: json['reviewer']["profilePicture"] ?? "",
      rating: (json["stars"] as num?)?.toDouble() ?? 0.0,
      comment: json["description"] ?? "",
    );
  }

  // To JSON method
  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "userName": userName,
      "userImage": userImage,
      "stars": rating,
      "description": comment,
    };
  }

  @override
  String toString() {
    return 'CommentModel{id: $id, userName: $userName, userImage: $userImage, rating: $rating, comment: $comment}';
  }
}
