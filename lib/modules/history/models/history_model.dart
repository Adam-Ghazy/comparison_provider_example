// To parse this JSON data, do
//
//     final historyModel = historyModelFromJson(jsonString);

import 'dart:convert';

HistoryModel historyModelFromJson(String str) =>
    HistoryModel.fromJson(json.decode(str));

String historyModelToJson(HistoryModel data) => json.encode(data.toJson());

class HistoryModel {
  DateTime? createdAt;
  DateTime? datetime;
  String? status;
  String? doctorId;
  String? doctorName;
  String? doctorPhoto;
  String? id;
  String? userId;

  HistoryModel({
    this.createdAt,
    this.datetime,
    this.status,
    this.doctorId,
    this.doctorName,
    this.doctorPhoto,
    this.id,
    this.userId,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) => HistoryModel(
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    datetime: json["datetime"] == null
        ? null
        : DateTime.parse(json["datetime"]),
    status: json["status"],
    doctorId: json["doctor_id"],
    doctorName: json["doctor_name"],
    doctorPhoto: json["doctor_photo"],
    id: json["id"],
    userId: json["user_id"],
  );

  Map<String, dynamic> toJson() => {
    "createdAt": createdAt?.toIso8601String(),
    "datetime": datetime?.toIso8601String(),
    "status": status,
    "doctor_id": doctorId,
    "doctor_name": doctorName,
    "doctor_photo": doctorPhoto,
    "id": id,
    "user_id": userId,
  };
}
