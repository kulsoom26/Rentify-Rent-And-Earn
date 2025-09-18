import 'package:rental_app/models/user_model.dart';

class ProductDetailResponse {
  final ProductDetailModel productDetail;
  final List<Product> topProducts;

  ProductDetailResponse(
      {required this.productDetail, required this.topProducts});
}

class ProductDetailModel {
  String id = "";
  String name = "";
  String category = "";
  String description = "";
  String status = "";
  String location = "";
  double priceTotal = 0.0;
  double priceDeposit = 0.0;
  double marketValue = 0.0;
  bool phoneNumberVisibility = false;
  UserModel creator = UserModel.empty();
  List<String> images = <String>[];
  List<String> bookingIds = <String>[];
  List<String> bookedDates = <String>[];
  String createdAt = "";
  String updatedAt = "";

  ProductDetailModel.empty();

  ProductDetailModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.status,
    required this.location,
    required this.priceTotal,
    required this.priceDeposit,
    required this.marketValue,
    required this.phoneNumberVisibility,
    required this.creator,
    required this.images,
    required this.bookingIds,
    required this.bookedDates,
    required this.createdAt,
    required this.updatedAt,
  });

  ProductDetailModel.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? "";
    name = json["name"] ?? "";
    category = json["category"] ?? "";
    description = json["description"] ?? "";
    status = json["status"] ?? "";
    location = json["location"] ?? "";
    priceTotal = (json["priceTotal"] ?? 0).toDouble();
    priceDeposit = (json["priceDeposit"] ?? 0).toDouble();
    marketValue = (json["marketValue"] ?? 0).toDouble();
    phoneNumberVisibility = json["phoneNumberVisibility"] ?? false;
    creator = UserModel.fromJson(json["creator"] ?? {});
    images = List<String>.from(json["images"] ?? []);
    bookingIds = List<String>.from(json["bookingIds"] ?? []);
    bookedDates = List<String>.from(json["bookedDates"] ?? []);
    createdAt = json["createdAt"] ?? "";
    updatedAt = json["updatedAt"] ?? "";
  }
}

class Product {
  String id = "";
  String name = "";
  double priceTotal = 0.0;
  double priceDeposit = 0.0;
  int requestCount = 0;
  List<String>? images;
  String? location = "";
  String? description = "";

  Product.empty();

  Product({
    required this.id,
    required this.name,
    required this.priceTotal,
    required this.priceDeposit,
    required this.requestCount,
    this.images,
    this.location,
    this.description,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? "";
    name = json["name"] ?? "";
    priceTotal = (json["priceTotal"] ?? 0).toDouble();
    priceDeposit = (json["priceDeposit"] ?? 0).toDouble();
    requestCount = json["requestCount"] ?? 0;
    images = (json["images"] as List<dynamic>?)
        ?.map((image) => image.toString())
        .toList();
    location = json["location"] ?? "";
    description = json["description"] ?? "";
  }
}

