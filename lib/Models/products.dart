// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  final String? docId;
  final String? name;
  final String? description;
  final String? price;
  final String? discountPrice;
  final bool? categoryId;
  final String? favourite;
  final String? stock;
  final String? userId;
  final int? createdAt;

  User({
    this.docId,
    this.name,
    this.description,
    this.price,
    this.discountPrice,
    this.categoryId,
    this.favourite,
    this.stock,
    this.userId,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    docId: json["docId"],
    name: json["name"],
    description: json["description"],
    price: json["price"],
    discountPrice: json["discountPrice"],
    categoryId: json["categoryId"],
    favourite: json["favourite"],
    stock: json["stock"],
    userId: json["userId"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "docId": docId,
    "name": name,
    "description": description,
    "price": price,
    "discountPrice": discountPrice,
    "categoryId": categoryId,
    "favourite": favourite,
    "stock": stock,
    "userId": userId,
    "createdAt": createdAt,
  };
}
