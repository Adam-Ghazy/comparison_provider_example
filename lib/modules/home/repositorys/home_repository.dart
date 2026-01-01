import 'package:dio/dio.dart';
import 'package:meet_dentist_app/modules/home/models/doctor_model.dart';
import 'package:meet_dentist_app/services/service_repository.dart';

class HomeRepository extends ServiceRepository {
  Future<bool> addDoctor(Map<String, dynamic> body) async {
    try {
      Response? json = await post("doctor", body, type: TypeBodyRequest.Json);
      bool? response = false;
      if (json!.statusCode == 201) {
        response = true;
      }
      return response;
    } catch (e) {
      return false;
    }
  }

  Future<List<DoctorModel>> getDoctorList() async {
    try {
      Response? json = await get("doctor");
      List<DoctorModel> response = [];
      if (json!.statusCode == 200) {
        var rawData = json.data;
        response = (rawData as List)
            .map((e) => DoctorModel.fromJson(e))
            .toList();
      }
      return response;
    } catch (e) {
      return [];
    }
  }
}
