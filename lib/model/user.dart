// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

class UserModel {
  final String? docId;
  final String? name;
  final String? address;
  final String? phone;
  final String? email;
  final int? createdAt;

  UserModel({
    this.docId,
    this.name,
    this.address,
    this.phone,
    this.email,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    docId: json["docId"],
    name: json["name"],
    address: json["address"],
    phone: json["phone"],
    email: json["email"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson(String userID) => {
    "docId": userID,
    "name": name,
    "address": address,
    "phone": phone,
    "email": email,
    "createdAt": createdAt,
  };
}
