import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meet_dentist_app/modules/home/models/doctor_model.dart';
import 'package:meet_dentist_app/modules/home/repositorys/home_repository.dart';

class HomeViewModel extends ChangeNotifier {
  HomeRepository repository = HomeRepository();
  User? user = FirebaseAuth.instance.currentUser;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<DoctorModel> _doctorList = [];
  List<DoctorModel> get doctorList => _doctorList;

  HomeViewModel() {
    getDoctorList();
  }

  Future<void> getDoctorList() async {
    _isLoading = true;
    notifyListeners();
    try {
      // Mengambil daftar dokter dari repository API
      _doctorList = await repository.getDoctorList();
    } catch (e) {
      // Handle error jika gagal mengambil data
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
