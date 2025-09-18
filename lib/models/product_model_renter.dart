class ProductModelRenter {
  String? id = "";
  String name = "";
  String creator = ""; 
  String category = "";
  int priceTotal = 0;
  int priceDeposit = 0;
  bool phoneNumberVisibility = false;
  String description = "";
  String location = "";
  List<String> bookingIds = <String>[];
  List<String> bookedDates = <String>[];
  int marketValue = 0;
  String createdAt = "";
  String updatedAt = "";
  String status = "";
  List<String> images = <String>[];

  ProductModelRenter.empty();

  ProductModelRenter({
     this.id,
    required this.name,
    required this.creator,
    required this.category,
    required this.priceTotal,
    required this.priceDeposit,
    required this.phoneNumberVisibility,
    required this.description,
    required this.location,
    required this.bookingIds,
    required this.bookedDates,
    required this.marketValue,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.images,
  });

  ProductModelRenter copyWith({
    String? id,
    String? name,
    String? creator,
    String? category,
    int? priceTotal,
    int? priceDeposit,
    bool? phoneNumberVisibility,
    String? description,
    String? location,
    List<String>? bookingIds,
    List<String>? bookedDates,
    int? marketValue,
    String? createdAt,
    String? updatedAt,
    String? status,
    List<String>? images,
  }) {
    return ProductModelRenter(
      id: id ?? this.id,
      name: name ?? this.name,
      creator: creator ?? this.creator,
      category: category ?? this.category,
      priceTotal: priceTotal ?? this.priceTotal,
      priceDeposit: priceDeposit ?? this.priceDeposit,
      phoneNumberVisibility: phoneNumberVisibility ?? this.phoneNumberVisibility,
      description: description ?? this.description,
      location: location ?? this.location,
      bookingIds: bookingIds ?? this.bookingIds,
      bookedDates: bookedDates ?? this.bookedDates,
      marketValue: marketValue ?? this.marketValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
      images: images ?? this.images,
    );
  }

  ProductModelRenter.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? json["id"] ?? id;
    name = json["name"] ?? name;
    creator = json["creator"] ?? creator;
    // UserModel.fromJson(json["creator"] ?? {}); 
    category = json["category"] ?? category;
    priceTotal = json["priceTotal"] ?? priceTotal;
    priceDeposit = json["priceDeposit"] ?? priceDeposit;
    phoneNumberVisibility = json["phoneNumberVisibility"] ?? phoneNumberVisibility;
    description = json["description"] ?? description;
    location = json["location"] ?? location;
    bookingIds = List<String>.from(json["bookingIds"] ?? []);
    bookedDates = List<String>.from(json["bookedDates"] ?? []);
    marketValue = json["marketValue"] ?? marketValue;
    createdAt = json["createdAt"] ?? createdAt;
    updatedAt = json["updatedAt"] ?? updatedAt;
    status = json["status"] ?? status;
    images = List<String>.from(json["images"] ?? []);
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "creator": creator, 
      "category": category,
      "priceTotal": priceTotal,
      "priceDeposit": priceDeposit,
      "phoneNumberVisibility": phoneNumberVisibility,
      "description": description,
      "location": location,
      "bookingIds": bookingIds,
      "bookedDates": bookedDates,
      "marketValue": marketValue,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "status": status,
      "images": images,
    };
  }

  @override
  String toString() {
    return 'ProductModelRenter{id: $id, name: $name, creator: $creator, category: $category, priceTotal: $priceTotal, priceDeposit: $priceDeposit, phoneNumberVisibility: $phoneNumberVisibility, description: $description, location: $location, marketValue: $marketValue, status: $status, images: $images}';
  }
}
