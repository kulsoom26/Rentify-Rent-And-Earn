import 'package:rental_app/models/request_model.dart';
import 'package:rental_app/models/user_model.dart';

class Booking {
  String id = "";
  UserModel renter = UserModel.empty();
  UserModel customer = UserModel.empty();
  double depositAmount = 0.0;
  double totalAmount = 0.0;
  String status = "";
  String agreementDate = "";
  String createdAt = "";
  String updatedAt = "";
  Request request = Request.empty();
  String signatureRenter = "";
  List<String> productImageBeforeByRentee = [];
  List<String> productImageBeforeByRenter = [];
  List<String> productImageAfterByRentee = [];
  List<String> productImageAfterByRenter = [];
  String paymentId = "";
  bool isProductDamaged = false;
  bool isProductDamagedByRentee = false;

  Booking.empty();

  Booking({
    required this.id,
    required this.renter,
    required this.customer,
    required this.depositAmount,
    required this.totalAmount,
    required this.status,
    required this.agreementDate,
    required this.createdAt,
    required this.updatedAt,
    required this.request,
    required this.signatureRenter,
    required this.productImageBeforeByRentee,
    required this.productImageBeforeByRenter,
    required this.productImageAfterByRentee,
    required this.productImageAfterByRenter,
    required this.paymentId,
    required this.isProductDamaged,
    required this.isProductDamagedByRentee,
  });

  Booking.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? id;
    renter = UserModel.fromJson(json["renter"] ?? {});
    customer = UserModel.fromJson(json["customer"] ?? {});
    depositAmount = (json["depositAmount"] ?? depositAmount).toDouble();
    totalAmount = (json["totalAmount"] ?? totalAmount).toDouble();
    status = json["status"] ?? status;
    agreementDate = json["agreementDate"] ?? agreementDate;
    createdAt = json["createdAt"] ?? createdAt;
    updatedAt = json["updatedAt"] ?? updatedAt;
    request = Request.fromJson(json["request"] ?? {});
    signatureRenter = json["signatureRenter"] ?? signatureRenter;
    productImageBeforeByRentee = List<String>.from(json["productImageBeforeByRentee"] ?? []);
    productImageBeforeByRenter = List<String>.from(json["productImageBeforeByRenter"] ?? []);
    productImageAfterByRentee = List<String>.from(json["productImageAfterByRentee"] ?? []);
    productImageAfterByRenter = List<String>.from(json["productImageAfterByRenter"] ?? []);
    paymentId = json["payment"] ?? "";
    isProductDamaged = json["isProductDamaged"] ?? false;
    isProductDamagedByRentee = json["isProductDamagedByRentee"] ?? false;
  }

  @override
  String toString() {
    return 'Booking{id: $id, renter: $renter, customer: $customer, depositAmount: $depositAmount, totalAmount: $totalAmount, status: $status}';
  }
}



class BookingRenterModel {
  String? id = "";
  String renterId = "";
  String customerId = "";
  DateTime agreementDate = DateTime.now();
  double depositAmount = 0.0;
  double totalAmount = 0.0;
  List<String> productImageBeforeByRentee = [];
  List<String> productImageBeforeByRenter = [];
  List<String> productImageAfterByRentee = [];
  List<String> productImageAfterByRenter = [];
  List<String> dates = <String>[];
  String? requestId = "";
  String signatureRenter = "";
  String? paymentId = "";
  String status = "ready";
  bool isProductDamaged = false;
  bool isProductDamagedByRentee = false;
  String createdAt = "";
  String updatedAt = "";
  List<Map<String, dynamic>> customerData = [];
  List<Map<String, dynamic>> productData = [];

  BookingRenterModel.empty();

  BookingRenterModel({
    this.id,
    required this.renterId,
    required this.customerId,
    required this.agreementDate,
    required this.depositAmount,
    required this.totalAmount,
    required this.productImageBeforeByRentee,
    required this.productImageBeforeByRenter,
    required this.productImageAfterByRentee,
    required this.productImageAfterByRenter,
    required this.dates,
    this.requestId,
    required this.signatureRenter,
    this.paymentId,
    required this.status,
    required this.isProductDamaged,
    required this.isProductDamagedByRentee,
    required this.createdAt,
    required this.updatedAt,
    required this.customerData,
    required this.productData,
  });

  BookingRenterModel copyWith({
    String? id,
    String? renterId,
    String? customerId,
    DateTime? agreementDate,
    double? depositAmount,
    double? totalAmount,
    List<String>? productImageBeforeByRentee,
    List<String>? productImageBeforeByRenter,
    List<String>? productImageAfterByRentee,
    List<String>? productImageAfterByRenter,
    List<String>? dates,
    String? requestId,
    String? signatureRenter,
    String? paymentId,
    String? status,
    bool? isProductDamaged,
    bool? isProductDamagedByRentee,
    String? createdAt,
    String? updatedAt,
    List<Map<String, dynamic>>? customerData,
    List<Map<String, dynamic>>? productData,
  }) {
    return BookingRenterModel(
      id: id ?? this.id,
      renterId: renterId ?? this.renterId,
      customerId: customerId ?? this.customerId,
      agreementDate: agreementDate ?? this.agreementDate,
      depositAmount: depositAmount ?? this.depositAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      productImageBeforeByRentee:
          productImageBeforeByRentee ?? this.productImageBeforeByRentee,
      productImageBeforeByRenter:
          productImageBeforeByRenter ?? this.productImageBeforeByRenter,
      productImageAfterByRentee:
          productImageAfterByRentee ?? this.productImageAfterByRentee,
      productImageAfterByRenter:
          productImageAfterByRenter ?? this.productImageAfterByRenter,
      dates: dates ?? this.dates,
      requestId: requestId ?? this.requestId,
      signatureRenter: signatureRenter ?? this.signatureRenter,
      paymentId: paymentId ?? this.paymentId,
      status: status ?? this.status,
      isProductDamaged: isProductDamaged ?? this.isProductDamaged,
      isProductDamagedByRentee:
          isProductDamagedByRentee ?? this.isProductDamagedByRentee,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      customerData: customerData ?? this.customerData,
      productData: productData ?? this.productData,
    );
  }

  BookingRenterModel.fromJson(Map<String, dynamic> json) {
    id = json["_id"]?.toString() ?? json["id"]?.toString() ?? id;
    renterId = json["renter"]?.toString() ?? renterId;
    customerId = json["customer"]?.toString() ?? customerId;
    agreementDate = DateTime.tryParse(json["agreementDate"]?.toString() ?? '') ?? agreementDate;
    depositAmount = (json["depositAmount"] ?? 0).toDouble();
    totalAmount = (json["totalAmount"] ?? 0).toDouble();
    productImageBeforeByRentee = (json["productImageBeforeByRentee"] as List?)?.map((e) => e.toString()).toList() ?? [];
    productImageBeforeByRenter = (json["productImageBeforeByRenter"] as List?)?.map((e) => e.toString()).toList() ?? [];
    productImageAfterByRentee = (json["productImageAfterByRentee"] as List?)?.map((e) => e.toString()).toList() ?? [];
    productImageAfterByRenter = (json["productImageAfterByRenter"] as List?)?.map((e) => e.toString()).toList() ?? [];
    dates = (json["dates"] as List?)?.map((date) => date?.toString() ?? "").toList() ?? [];
    requestId = json["request"]?.toString();
    signatureRenter = json["signatureRenter"]?.toString() ?? signatureRenter;
    paymentId = json["payment"]?.toString();
    status = json["status"]?.toString() ?? status;
    isProductDamaged = json["isProductDamaged"] ?? false;
    isProductDamagedByRentee = json["isProductDamagedByRentee"] ?? false;
    createdAt = json["createdAt"]?.toString() ?? createdAt;
    updatedAt = json["updatedAt"]?.toString() ?? updatedAt;
    customerData = (json["customerData"] as List?)?.map((e) => Map<String, dynamic>.from(e)).toList() ?? [];
    productData = (json["productData"] as List?)?.map((e) => Map<String, dynamic>.from(e)).toList() ?? [];
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "renter": renterId,
      "customer": customerId,
      "agreementDate": agreementDate.toIso8601String(),
      "depositAmount": depositAmount,
      "totalAmount": totalAmount,
      "productImageBeforeByRentee": productImageBeforeByRentee,
      "productImageBeforeByRenter": productImageBeforeByRenter,
      "productImageAfterByRentee": productImageAfterByRentee,
      "productImageAfterByRenter": productImageAfterByRenter,
      "dates": dates,
      "request": requestId,
      "signatureRenter": signatureRenter,
      "payment": paymentId,
      "status": status,
      "isProductDamaged": isProductDamaged,
      "isProductDamagedByRentee": isProductDamagedByRentee,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "customerData": customerData,
      "productData": productData,
    };
  }

  @override
  String toString() {
    return 'BookingRenterModel{id: $id, renterId: $renterId, customerId: $customerId, agreementDate: $agreementDate, depositAmount: $depositAmount, totalAmount: $totalAmount, productImageBeforeByRentee: $productImageBeforeByRentee, productImageBeforeByRenter: $productImageBeforeByRenter, productImageAfterByRentee: $productImageAfterByRentee, productImageAfterByRenter: $productImageAfterByRenter, dates: $dates, requestId: $requestId, signatureRenter: $signatureRenter, paymentId: $paymentId, status: $status, isProductDamaged: $isProductDamaged, isProductDamagedByRentee: $isProductDamagedByRentee, createdAt: $createdAt, updatedAt: $updatedAt, customerData: $customerData, productData: $productData}';
  }
}
