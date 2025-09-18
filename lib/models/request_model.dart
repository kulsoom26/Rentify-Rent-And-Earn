import 'package:rental_app/models/base_abstract_class.dart';
import 'package:rental_app/models/product_model.dart';

class RequestModel extends BookingBase<ProductDetailModel> {
  RequestModel({
    required super.product,
    required super.agreementDate,
    required super.renteeName,
    required dynamic rentalPeriod,
    required super.bookingStatus,
  }) : super(
          rentalPeriod: rentalPeriod,
        );
}

class RequestRenteeModel {
  final ProductDetailModel product;
  final String agreementDate;
  final String renteeName;
  final List<DateTime> rentalPeriod;
  final String bookingStatus;

  RequestRenteeModel({
    required this.product,
    required this.agreementDate,
    required this.renteeName,
    required this.rentalPeriod,
    required this.bookingStatus,
  });
}

class RequestModelRenter {
  String? id = "";
  String productId = "";
  String customerId = "";
  String renterId = "";
  List<String> dates = <String>[];
  String signatureCustomer = "";
  String status = "pending";
  String createdAt = "";
  String updatedAt = "";
  double amount = 0.0;
  double rent = 0.0;
  List<Map<String, dynamic>> customerData = [];
  List<Map<String, dynamic>> productData = [];

  RequestModelRenter.empty();

  RequestModelRenter({
    this.id,
    required this.productId,
    required this.customerId,
    required this.renterId,
    required this.dates,
    required this.amount,
    required this.rent,
    required this.signatureCustomer,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.customerData,
    required this.productData,
  });

  RequestModelRenter copyWith({
    String? id,
    String? productId,
    String? customerId,
    String? renterId,
    List<String>? dates,
    String? signatureCustomer,
    String? status,
    double? amount,
    double? rent,
    String? createdAt,
    String? updatedAt,
    List<Map<String, dynamic>>? customerData,
    List<Map<String, dynamic>>? productData,
  }) {
    return RequestModelRenter(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      customerId: customerId ?? this.customerId,
      renterId: renterId ?? this.renterId,
      dates: dates ?? this.dates,
      amount: amount ?? this.amount,
      rent: rent ?? this.rent,
      signatureCustomer: signatureCustomer ?? this.signatureCustomer,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      customerData: customerData ?? this.customerData,
      productData: productData ?? this.productData,
    );
  }

  RequestModelRenter.fromJson(Map<String, dynamic> json) {
    id = json["_id"]?.toString() ?? json["id"]?.toString() ?? id;
    productId = json["product"]?["_id"]?.toString() ?? productId;
    customerId = json["customer"]?.toString() ?? customerId;
    renterId = json["renter"]?["_id"]?.toString() ?? renterId;

    dates = (json["dates"] as List?)
            ?.map((date) => date?.toString() ?? "")
            .toList() ??
        [];

    signatureCustomer =
        json["signatureCustomer"]?.toString() ?? signatureCustomer;
    amount = json["amount"] != null
        ? double.tryParse(json["amount"].toString()) ?? 0.0
        : 0.0;
    rent = json["rent"] != null
        ? double.tryParse(json["rent"].toString()) ?? 0.0
        : 0.0;
    status = json["status"]?.toString() ?? status;
    createdAt = json["createdAt"]?.toString() ?? createdAt;
    updatedAt = json["updatedAt"]?.toString() ?? updatedAt;

    customerData = (json["customerData"] as List?)
            ?.map((e) =>
                (e as Map).map((key, value) => MapEntry(key.toString(), value)))
            .toList()
            .cast<Map<String, dynamic>>() ??
        [];

    productData = (json["productData"] as List?)
            ?.map((e) =>
                (e as Map).map((key, value) => MapEntry(key.toString(), value)))
            .toList()
            .cast<Map<String, dynamic>>() ??
        [];
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "product": productId,
      "customer": customerId,
      "renter": renterId,
      "dates": dates,
      "signatureCustomer": signatureCustomer,
      "status": status,
      "amount": amount,
      "rent": rent,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "customerData": customerData,
      "productData": productData,
    };
  }

  @override
  String toString() {
    return 'RequestModelRenter{id: $id, productId: $productId, customerId: $customerId,amount: $amount, rent: $rent, renterId: $renterId, dates: $dates, signatureCustomer: $signatureCustomer, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, customerData: $customerData, productData: $productData}';
  }
}

class Request {
  String id = "";
  Product product = Product.empty();
  String customerId = "";
  String renterId = "";
  List<String> dates = <String>[];
  String status = "";
  String createdAt = "";
  String updatedAt = "";
  List<String> productImageBefore = <String>[];
  List<String> productImageAfter = <String>[];
  String signatureCustomer = "";
  String signatureRenter = "";

  Request.empty();

  Request({
    required this.id,
    required this.product,
    required this.customerId,
    required this.renterId,
    required this.dates,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.productImageBefore,
    required this.productImageAfter,
    required this.signatureCustomer,
    required this.signatureRenter,
  });

  Request.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? id;
    product = Product.fromJson(json["product"] ?? {});
    customerId = json["customer"] ?? customerId;
    renterId = json["renter"] ?? renterId;
    dates = List<String>.from(json["dates"] ?? []);
    status = json["status"] ?? status;
    createdAt = json["createdAt"] ?? createdAt;
    updatedAt = json["updatedAt"] ?? updatedAt;
    productImageBefore = List<String>.from(json["productImageBefore"] ?? []);
    productImageAfter = List<String>.from(json["productImageAfter"] ?? []);
    signatureCustomer = json["signatureCustomer"] ?? signatureCustomer;
    signatureRenter = json["signatureRenter"] ?? signatureRenter;
  }

  @override
  String toString() {
    return 'Request{id: $id, product: $product, customerId: $customerId, renterId: $renterId, status: $status}';
  }
}
