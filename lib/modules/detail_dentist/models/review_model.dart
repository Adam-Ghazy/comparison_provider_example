// To parse this JSON data, do
//
//     final reviewModel = reviewModelFromJson(jsonString);

import 'dart:convert';

ReviewModel reviewModelFromJson(String str) =>
    ReviewModel.fromJson(json.decode(str));

String reviewModelToJson(ReviewModel data) => json.encode(data.toJson());

class ReviewModel {
  DateTime? createdAt;
  int? rating;
  String? comment;
  String? userId;
  String? userName;
  String? userPhoto;
  String? id;
  String? doctorId;

  ReviewModel({
    this.createdAt,
    this.rating,
    this.comment,
    this.userId,
    this.userName,
    this.userPhoto,
    this.id,
    this.doctorId,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    rating: json["rating"],
    comment: json["comment"],
    userId: json["user_id"],
    userName: json["user_name"],
    userPhoto: json["user_photo"],
    id: json["id"],
    doctorId: json["doctor_id"],
  );

  Map<String, dynamic> toJson() => {
    "createdAt": createdAt?.toIso8601String(),
    "rating": rating,
    "comment": comment,
    "user_id": userId,
    "user_name": userName,
    "user_photo": userPhoto,
    "id": id,
    "doctor_id": doctorId,
  };
}
