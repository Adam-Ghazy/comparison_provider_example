// To parse this JSON data, do
//
//     final doctorModel = doctorModelFromJson(jsonString);

import 'dart:convert';

DoctorModel doctorModelFromJson(String str) =>
    DoctorModel.fromJson(json.decode(str));

String doctorModelToJson(DoctorModel data) => json.encode(data.toJson());

class DoctorModel {
  DateTime? createdAt;
  String? name;
  String? photo;
  String? clinicName;
  List<String>? specialization;
  String? address;
  String? email;
  String? phoneNumber;
  int? since;
  String? desc;
  String? id;

  DoctorModel({
    this.createdAt,
    this.name,
    this.photo,
    this.clinicName,
    this.specialization,
    this.address,
    this.email,
    this.phoneNumber,
    this.since,
    this.desc,
    this.id,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    name: json["name"],
    photo: json["photo"],
    clinicName: json["clinic_name"],
    specialization: json["specialization"] == null
        ? []
        : List<String>.from(json["specialization"]!.map((x) => x)),
    address: json["address"],
    email: json["email"],
    phoneNumber: json["phone_number"],
    since: json["since"],
    desc: json["desc"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "createdAt": createdAt?.toIso8601String(),
    "name": name,
    "photo": photo,
    "clinic_name": clinicName,
    "specialization": specialization == null
        ? []
        : List<dynamic>.from(specialization!.map((x) => x)),
    "address": address,
    "email": email,
    "phone_number": phoneNumber,
    "since": since,
    "desc": desc,
    "id": id,
  };
}
