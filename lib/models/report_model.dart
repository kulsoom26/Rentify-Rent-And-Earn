import 'package:rental_app/models/user_model.dart';

import 'product_model_renter.dart';


class ReportModel {
  String id;
  UserModel reporter;
  ProductModelRenter product;
  String reason;
  String detail;
  String status;
  String createdAt;
  String updatedAt;

  ReportModel({
    required this.id,
    required this.reporter,
    required this.product,
    required this.reason,
    required this.detail,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json["_id"] ?? "",
      reporter: UserModel.fromJson(json["user"] ?? {}),
      product: ProductModelRenter.fromJson(json["product"] ?? {}),
      reason: json["reason"] ?? "",
      detail: json["detail"] ?? "",
      status: json["status"] ?? "",
      createdAt: json["createdAt"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "user": reporter.toJson(),
      "product": product.toJson(),
      "reason": reason,
      "detail": detail,
      "status": status,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
    };
  }

  @override
  String toString() {
    return 'ReportModel{id: $id, reporter: $reporter, product: $product, reason: $reason, detail: $detail, status: $status, createdAt: $createdAt, updatedAt: $updatedAt}';
  }
}
