import 'package:rental_app/models/product_model_renter.dart';
import 'package:rental_app/models/user_model.dart';

class BookingExtensionModel {
  String? id;
  String renterId;
  String customerId;
  String bookingId;
  String productId;
  String status;
  double rent;
  List<String> dates;
  String createdAt;
  String updatedAt;

  UserModel? customer;
  ProductModelRenter? product;

  BookingExtensionModel.empty()
      : id = "",
        renterId = "",
        customerId = "",
        bookingId = "",
        productId = "",
        status = "pending",
        rent = 0.0,
        dates = <String>[],
        createdAt = "",
        updatedAt = "";

  BookingExtensionModel({
    this.id,
    required this.renterId,
    required this.customerId,
    required this.bookingId,
    required this.productId,
    required this.status,
    required this.rent,
    required this.dates,
    required this.createdAt,
    required this.updatedAt,
    this.customer,
    this.product,
  });

  BookingExtensionModel.fromJson(Map<String, dynamic> json)
      : id = json["_id"]?.toString() ?? json["id"]?.toString() ?? "",
        renterId = "",
        customerId = "",
        bookingId = "",
        productId = "",
        status = "pending",
        rent = 0.0,
        dates = <String>[],
        createdAt = "",
        updatedAt = "" {
    // 1) If "booking" is a Map, get its _id; otherwise use the string
    if (json["booking"] is Map) {
      bookingId = json["booking"]["_id"]?.toString() ?? bookingId;
    } else {
      bookingId = json["booking"]?.toString() ?? bookingId;
    }

    // 2) If "product" is a Map, parse sub-model & store productId
    if (json["product"] is Map) {
      final productMap = json["product"] as Map<String, dynamic>;
      productId = productMap["_id"]?.toString() ?? productId;
      product = ProductModelRenter.fromJson(productMap);
    } else {
      productId = json["product"]?.toString() ?? productId;
    }

    // 3) If "customer" is a Map, parse sub-model & store customerId
    if (json["customer"] is Map) {
      final customerMap = json["customer"] as Map<String, dynamic>;
      customerId = customerMap["_id"]?.toString() ?? customerId;
      customer = UserModel.fromJson(customerMap);
    } else {
      customerId = json["customer"]?.toString() ?? customerId;
    }

    // 4) If "renter" is a Map, store renterId from _id; else use the string
    if (json["renter"] is Map) {
      renterId = json["renter"]["_id"]?.toString() ?? renterId;
    } else {
      renterId = json["renter"]?.toString() ?? renterId;
    }

    // 5) Other fields
    rent = (json["rent"] ?? 0).toDouble();
    dates = (json["dates"] as List?)
            ?.map((date) => date?.toString() ?? "")
            .toList() ??
        [];
    status = json["status"]?.toString() ?? status;
    createdAt = json["createdAt"]?.toString() ?? createdAt;
    updatedAt = json["updatedAt"]?.toString() ?? updatedAt;
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "renter": renterId,
      // "customer": customerId,
      "booking": bookingId,
      // "product": productId,
      "rent": rent,
      "dates": dates,
      "status": status,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "customer": customer?.toJson(),
      "product": product?.toJson(),
    };
  }
}
