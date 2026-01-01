import 'package:dio/dio.dart';
import 'package:meet_dentist_app/modules/history/models/history_model.dart';
import 'package:meet_dentist_app/services/service_repository.dart';

class HistoryRepository extends ServiceRepository {
  Future<List<HistoryModel>> getHistory(String id) async {
    try {
      Response? json = await get("users/$id/appointments");
      List<HistoryModel> response = [];
      if (json!.statusCode == 200) {
        var rawData = json.data;
        response = (rawData as List)
            .map((e) => HistoryModel.fromJson(e))
            .toList();
      }
      return response;
    } catch (e) {
      return [];
    }
  }

  Future<bool> cretateReview(Map<String, dynamic> body, String id) async {
    try {
      Response? json = await post(
        "doctor/$id/review",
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
