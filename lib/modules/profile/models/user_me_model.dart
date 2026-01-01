// To parse this JSON data, do
//
//     final userMeModel = userMeModelFromJson(jsonString);

import 'dart:convert';

UserMeModel userMeModelFromJson(String str) =>
    UserMeModel.fromJson(json.decode(str));

String userMeModelToJson(UserMeModel data) => json.encode(data.toJson());

class UserMeModel {
  DateTime? createdAt;
  String? name;
  String? photo;
  String? email;
  String? firebaseId;
  String? id;

  UserMeModel({
    this.createdAt,
    this.name,
    this.photo,
    this.email,
    this.firebaseId,
    this.id,
  });

  factory UserMeModel.fromJson(Map<String, dynamic> json) => UserMeModel(
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    name: json["name"],
    photo: json["photo"],
    email: json["email"],
    firebaseId: json["firebase_id"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "createdAt": createdAt?.toIso8601String(),
    "name": name,
    "photo": photo,
    "email": email,
    "firebase_id": firebaseId,
    "id": id,
  };
}
