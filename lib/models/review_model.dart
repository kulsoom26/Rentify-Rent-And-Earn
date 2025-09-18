class ReviewModel {
  final String? id;
  final String customer;
  final int stars;
  final String description;
  final String rentor;

  ReviewModel.empty()
      : id = "",
        customer = "",
        stars = 0,
        description = "",
        rentor = "";

  ReviewModel({
    this.id,
    required this.customer,
    required this.stars,
    required this.description,
    required this.rentor,
  });

  ReviewModel copyWith({
    String? id,
    String? customer,
    int? stars,
    String? description,
    String? rentor,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      customer: customer ?? this.customer,
      stars: stars ?? this.stars,
      description: description ?? this.description,
      rentor: rentor ?? this.rentor,
    );
  }

  // From JSON constructor
  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json["_id"] ?? json["id"] ?? "",
      customer: json["customer"] ?? "",
      stars: (json["stars"] as num?)?.toInt() ?? 0,
      description: json["description"] ?? "",
      rentor: json["rentor"] ?? "",
    );
  }

  // To JSON method
  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "customer": customer,
      "stars": stars,
      "description": description,
      "rentor": rentor,
    };
  }

  @override
  String toString() {
    return 'ReviewModel{id: $id, customer: $customer, stars: $stars, description: $description, rentor: $rentor}';
  }
}
