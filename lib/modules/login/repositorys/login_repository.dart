import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_repository.dart';

class LoginRepository extends ServiceRepository {
  Future<UserMeModel?> checkUserExits(String userId) async {
    try {
      Response? json = await get("users?firebase_id=$userId");
      inspect(json);
      UserMeModel? response;
      if (json!.statusCode == 200) {
        var rawData = json.data;
        if ((rawData as List).any((e) => e["firebase_id"] == userId)) {
          response = UserMeModel.fromJson(rawData[0]);
        }
      }
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<UserMeModel?> registerUser(Map<String, dynamic> body) async {
    try {
      Response? json = await post("users", body, type: TypeBodyRequest.Json);
      UserMeModel? response;
      if (json!.statusCode == 201) {
        var rawData = json.data;
        response = UserMeModel.fromJson(rawData);
      }
      return response;
    } catch (e) {
      return null;
    }
  }
}
