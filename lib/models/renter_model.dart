import 'package:rental_app/models/comment_model.dart';

class Renter {
  String id = "";
  String name = "";
  String email = "";
  String location = "";
  String bio = "";
  String profilePicture = "";
  List<CommentModel> reviews = [];
  double? averageRating;
  int totalReviews = 0;

  Renter.empty();

  Renter({
    required this.id,
    required this.name,
    required this.email,
    required this.location,
    required this.bio,
    required this.profilePicture,
    required this.reviews,
    required this.averageRating,
    required this.totalReviews,
  });

  Renter.fromJson(Map<String, dynamic> json) {
    id = json['renter']["_id"] ?? "";
    name = json['renter']["name"] ?? "";
    email = json['renter']["email"] ?? "";
    location = json['renter']["location"] ?? "";
    bio = json['renter']["bio"] ?? "";
    profilePicture = json['renter']["profilePicture"] ?? "";
    reviews = (json['renter']["reviews"] as List)
        .map((review) => CommentModel.fromJson(review))
        .toList();
    averageRating = json["averageRating"]?.toDouble();
    totalReviews = json["totalReviews"] ?? 0;
  }
}

class RenterModel {
  final String renterName;
  final String image;
  final double rating;
  final String phoneNumber;
  final String bio;
  final String location;
  final List<CommentModel> comments;

  RenterModel({
    required this.renterName,
    required this.image,
    required this.rating,
    required this.phoneNumber,
    required this.bio,
    required this.location,
    required this.comments,
  });

  RenterModel copyWith({
    String? renterName,
    String? image,
    double? rating,
    String? phoneNumber,
    String? bio,
    String? location,
    List<CommentModel>? comments,
  }) {
    return RenterModel(
      renterName: renterName ?? this.renterName,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      comments: comments ?? this.comments,
    );
  }
}
