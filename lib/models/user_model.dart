class UserModel {
  String name = "UnKnown";
  String userId = "";
  List<String> userRole = <String>[];
  List<String> reviews = <String>[];
  List<String> products = <String>[];
  List<String> groups = <String>[];
  List<String> favProducts = <String>[];
  String userType = "";
  String profilePic = "";
  String drivingLicense = "";
  String createdAt = "";
  String updatedAt = "";
  String image = "";
  String status = "";
  String phoneNumber = "";
  String email = "";
  String password = "";
  String bio = "";
  String location = "";
  String contact = "";

  UserModel.empty();

  UserModel({
    required this.name,
    required this.userType,
    required this.image,
    required this.drivingLicense,
    required this.status,
    required this.email,
    required this.bio,
    required this.location,
    required this.contact,
  });

  UserModel copyWith({
    String? name,
    String? userType,
    String? image,
    String? drivingLicense,
    String? status,
    String? email,
    String? bio,
    String? location,
    String? contact,
  }) {
    return UserModel(
      name: name ?? this.name,
      userType: userType ?? this.userType,
      image: image ?? this.image,
      drivingLicense: drivingLicense ?? this.drivingLicense,
      status: status ?? this.status,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      contact: contact ?? this.contact,
    );
  }

  Map<String, dynamic> toSignUpJson() {
    return {
      "email": email,
      "password": password,
      "phoneNumber": phoneNumber,
    };
  }

  UserModel.fromJson(Map<String, dynamic> json) {
    userId = json["_id"] ?? json["id"] ?? userId;
    email = json["email"] ?? email;
    status = json["status"] ?? status;
    name = json["name"] ?? name;
    phoneNumber = json["phoneNumber"] ?? phoneNumber;
    location = json["location"] ?? location;
    bio = json["bio"] ?? bio;
    if (json["role"] is List) {
      for (var result in json["role"]) {
        if (result is String) {
          userRole.add(result);
        }
      }
    }
    if (json["reviews"] is List) {
      for (var result in json["reviews"]) {
        if (result is String) {
          reviews.add(result);
        }
      }
    }
    if (json["products"] is List) {
      for (var result in json["products"]) {
        if (result is String) {
          products.add(result);
        }
      }
    }
    if (json["groups"] is List) {
      for (var result in json["groups"]) {
        if (result is String) {
          groups.add(result);
        }
      }
    }
    if (json["favProducts"] is List) {
      for (String result in json["favProducts"]) {
        favProducts.add(result);
      }
    }
    profilePic = json["profilePicture"] ?? profilePic;
    drivingLicense = json["drivingLicense"] ?? drivingLicense;
    createdAt = json["createdAt"] ?? createdAt;
    updatedAt = json["updatedAt"] ?? updatedAt;
  }
  Map<String, dynamic> toJson() {
    return {
      "_id": userId,
      "name": name,
      "email": email,
      "phoneNumber": phoneNumber,
      "location": location,
      "bio": bio,
      "userRole": userRole,
      "reviews": reviews,
      "products": products,
      "groups": groups,
      "userType": userType,
      "profilePicture": profilePic,
      "drivingLicense": drivingLicense,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "status": status,
      "image": image,
      "contact": contact,
    };}

  @override
  String toString() {
    return 'UserModel{name: $name, userType: $userType, image: $profilePic,drivingLicense: $drivingLicense, status: $status, email: $email, bio: $bio, location: $location, contact: $phoneNumber, favProducts: $favProducts}';
  }
}
