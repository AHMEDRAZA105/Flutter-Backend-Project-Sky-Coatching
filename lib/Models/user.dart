// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  final String? docId;
  final String? categoryName;
  final String? image;
  final int? createdAt;

  User({
    this.docId,
    this.categoryName,
    this.image,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    docId: json["docId"],
    categoryName: json["categoryName"],
    image: json["image"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "docId": docId,
    "categoryName": categoryName,
    "image": image,
    "createdAt": createdAt,
  };
}
