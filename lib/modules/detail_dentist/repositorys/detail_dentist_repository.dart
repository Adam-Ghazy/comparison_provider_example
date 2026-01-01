import 'package:dio/dio.dart';
import 'package:meet_dentist_app/modules/detail_dentist/models/doctor_model.dart';
import 'package:meet_dentist_app/modules/detail_dentist/models/review_model.dart';
import 'package:meet_dentist_app/services/service_repository.dart';

class DetailDentistRepository extends ServiceRepository {
  Future<DoctorModel?> getDetailDentist(String id) async {
    try {
      Response? json = await get("doctor/$id");
      DoctorModel? response;
      if (json!.statusCode == 200) {
        var rawData = json.data;
        response = DoctorModel.fromJson(rawData);
      }
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<List<ReviewModel>> getReview(String id) async {
    try {
      Response? json = await get("doctor/$id/review");
      List<ReviewModel> response = [];
      if (json!.statusCode == 200) {
        var rawData = json.data;
        response = (rawData as List)
            .map((e) => ReviewModel.fromJson(e))
            .toList();
      }
      return response;
    } catch (e) {
      return [];
    }
  }

  Future<bool> makeAppointment(Map<String, dynamic> body, String id) async {
    try {
      Response? json = await post(
        "users/$id/appointments",
        body,
        type: TypeBodyRequest.Json,
      );
      bool? response = false;
      if (json!.statusCode == 201) {
        response = true;
      }
      return response;
    } catch (e) {
      return false;
    }
  }
}
