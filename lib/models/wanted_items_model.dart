class WantedItem {
  String id = "";
  String itemName = "";
  String description = "";
  String dateNeeded = "";
  String category = "";
  List<String> images = <String>[];
  String customer = "";
  String createdAt = "";
  String updatedAt = "";
  Location location = Location.empty();

  WantedItem.empty();

  WantedItem({
    required this.id,
    required this.itemName,
    required this.description,
    required this.dateNeeded,
    required this.images,
    required this.category,
    required this.customer,
    required this.createdAt,
    required this.updatedAt,
    required this.location,
  });

  WantedItem copyWith({
    String? id,
    String? itemName,
    String? description,
    String? dateNeeded,
    String? category,
    List<String>? images,
    String? customer,
    String? createdAt,
    String? updatedAt,
    Location? location,
  }) {
    return WantedItem(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      category: category ?? this.category,
      dateNeeded: dateNeeded ?? this.dateNeeded,
      images: images ?? this.images,
      customer: customer ?? this.customer,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      location: location ?? this.location,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "itemName": itemName,
      "description": description,
      "category": category,
      "dateNeeded": dateNeeded,
      "images": images,
      "customer": customer,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "location": location.toJson(),
    };
  }

  WantedItem.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? id;
    itemName = json["itemName"] ?? itemName;
    description = json["description"] ?? description;
    category = json["category"] ?? category;
    dateNeeded = json["dateNeeded"] ?? dateNeeded;
    if (json["images"] is List) {
      for (String result in json["images"]) {
        images.add(result);
      }
    }
    customer = json["customer"] ?? customer;
    createdAt = json["createdAt"] ?? createdAt;
    updatedAt = json["updatedAt"] ?? updatedAt;
    location = Location.fromJson(json["location"] ?? {});
  }

  @override
  String toString() {
    return 'WantedItem{id: $id, itemName: $itemName, description: $description, category: $category ,dateNeeded: $dateNeeded, images: $images, customer: $customer, createdAt: $createdAt, updatedAt: $updatedAt, location: $location}';
  }
}

class Location {
  double lat = 0.0;
  double lng = 0.0;

  Location.empty();

  Location({
    required this.lat,
    required this.lng,
  });

  Location copyWith({
    double? lat,
    double? lng,
  }) {
    return Location(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "lat": lat,
      "lng": lng,
    };
  }

  Location.fromJson(Map<String, dynamic> json) {
    lat = json["lat"] ?? lat;
    lng = json["lng"] ?? lng;
  }

  @override
  String toString() {
    return 'Location{lat: $lat, lng: $lng}';
  }
}