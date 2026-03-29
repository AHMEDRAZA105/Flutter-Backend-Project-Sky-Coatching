// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  final String? docId;
  final String? name;
  final String? email;
  final String? phone;
  final String? address;
  final bool? iscompleted;
  final int? createdAt;

  User({
    this.docId,
    this.name,
    this.email,
    this.phone,
    this.address,
    this.iscompleted,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    docId: json["docId"],
    name: json["name"],
    email: json["email"],
    phone: json["phone"],
    address: json["address"],
    iscompleted: json["iscompleted"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "docId": docId,
    "name": name,
    "email": email,
    "phone": phone,
    "address": address,
    "iscompleted": iscompleted,
    "createdAt": createdAt,
  };
}
