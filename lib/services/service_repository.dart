import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';
import 'package:meet_dentist_app/services/navigation_service.dart';

enum TypeBodyRequest { FormData, Json, Other }

class ServiceRepository {
  var dio = Dio();
  ServiceRepository() {
    init();
    interceptor();
  }

  void init() {
    dio
      ..options.baseUrl =
          "https://694d0865da5ddabf00382263.mockapi.io/api/mobile/"
      ..options.headers["Content-Type"] = "application/json"
      ..options.headers["Accept"] = "application/json"
      ..options.connectTimeout = Duration(seconds: 5);

    // if (_token != null) {
    //   _dio.options.headers['authorization'] = 'Bearer $_token';
    // }
  }

  Future<void> interceptor() async {
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          print(
            ("Error ${error.response?.statusCode} di url ${error.requestOptions.uri}"),
          );
          if (error.response?.statusCode == 401) {
            // try {
            // final newToken = await refreshToken(_token!);

            // if (newToken != null) {
            //   final requestOptions = error.requestOptions;
            //   requestOptions.headers['authorization'] = 'Bearer $newToken';

            //   final response = await dio.fetch(requestOptions);
            //   return handler.resolve(response);
            // }
            // } catch (e) {
            //   Get.offAllNamed(LoginPage.routeName);
            // }
            NavigationService.navigatorKey.currentState
                ?.pushNamedAndRemoveUntil(
                  LoginPage.routeName,
                  (route) => false,
                );
          }

          handler.next(error);
        },
      ),
    );
  }

  Future<Response?> get(String path, {Options? option}) async {
    try {
      Response json = await dio.get(path, options: option);

      return json;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception("Connection  Timeout Exception");
      } else if (e.response != null) {
        var rawData = e.response;
        var response = rawData!.data['meta']['message'] ?? " terjadi kesalahan";
        throw response;
      } else {
        throw e.message ?? "";
      }
    } on TimeoutException catch (e) {
      throw "Proses terlalu lama $e";
    } catch (e) {
      throw "Terjadi kesalahan : ${e.toString()}";
    }
  }

  Future<Response?> post(
    String path,
    Map<String, dynamic> body, {
    TypeBodyRequest type = TypeBodyRequest.FormData,
    Options? option,
  }) async {
    try {
      Object? formData;
      switch (type) {
        case TypeBodyRequest.FormData:
          formData = FormData.fromMap(body);
          break;
        case TypeBodyRequest.Json:
          formData = jsonEncode(body);
          break;
        default:
          formData = FormData.fromMap(body);
      }

      Response json = await dio.post(path, data: formData, options: option);

      return json;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception("Connection  Timeout Exception");
      } else if (e.response != null) {
        var rawData = e.response;
        List<Map<String, dynamic>> errors = [];
        if (rawData!.data['meta']['errors'] != null) {
          if (rawData.data['meta']['errors'] is List) {
            errors = (rawData.data['meta']['errors'] as List).map((e) {
              return Map<String, dynamic>.from(e);
            }).toList();
          } else {
            errors = [
              Map<String, dynamic>.from(rawData.data['meta']['errors']),
            ];
          }
        }
        var response = rawData.data['meta']['message'] ?? " terjadi kesalahan";
        throw errors.isNotEmpty
            ? errors.first.values.first[0].toString()
            : response;
      } else {
        throw e.message ?? "Terjadi kesalahan, silahkan coba lagi";
      }
    } on TimeoutException catch (e) {
      throw "Proses terlalu lama $e";
    } catch (e) {
      throw "Terjadi kesalahan : ${e.toString()}";
    }
  }
}
