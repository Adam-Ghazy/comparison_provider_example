import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/helpers/snackbar_helper.dart';
import 'package:meet_dentist_app/modules/detail_dentist/models/doctor_model.dart';
import 'package:meet_dentist_app/modules/detail_dentist/models/review_model.dart';
import 'package:meet_dentist_app/modules/detail_dentist/repositorys/detail_dentist_repository.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';

class DetailDentistViewModel extends ChangeNotifier {
  final String id;
  DetailDentistViewModel(this.id) {
    getDetailDentist();
  }

  UserMeModel? user = PreferenceService.getProfileMe();
  DetailDentistRepository repository = DetailDentistRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  DoctorModel? _doctorDetail;
  DoctorModel? get doctorDetail => _doctorDetail;

  List<ReviewModel> _reviewList = [];
  List<ReviewModel> get reviewList => _reviewList;

  double _reviewAverage = 0.0;
  double get reviewAverage => _reviewAverage;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  DateTime? _date;
  DateTime? get date => _date;

  Future<void> getDetailDentist() async {
    _isLoading = true;
    notifyListeners();
    try {
      _doctorDetail = await repository.getDetailDentist(id);
      await getReviewList(); // Chained call
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getReviewList() async {
    try {
      _reviewList = await repository.getReview(id);
      if (_reviewList.isNotEmpty) {
        _reviewAverage =
            _reviewList.map((e) => e.rating ?? 0.0).reduce((a, b) => a + b) /
            _reviewList.length;
      } else {
        _reviewAverage = 0.0;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    // No explicit notifyListeners here as it's called within getDetailDentist's context or needs one if called independently
    if (!_isLoading) notifyListeners();
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      _date = picked;
      dateController.text = DateFormat("dd MMM yyyy").format(picked);
      notifyListeners();
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.input,
    );
    if (picked != null && _date != null) {
      _date = _date!.copyWith(hour: picked.hour, minute: picked.minute);
      if (context.mounted) {
        timeController.text = picked.format(context);
      }
      notifyListeners();
    }
  }

  Future<void> makeAppointment(BuildContext context) async {
    if (formKey.currentState!.validate() &&
        _date != null &&
        _doctorDetail != null) {
      Navigator.pop(context); // Close bottom sheet
      DialogHelper.showLoading(context);

      try {
        final resp = await repository.makeAppointment({
          'datetime': _date!.toIso8601String(),
          'status': "pending",
          'doctor_id': _doctorDetail!.id,
          'doctor_name': _doctorDetail!.name,
          'doctor_photo': _doctorDetail!.photo,
        }, user!.id!);

        if (context.mounted) {
          DialogHelper.hideLoading(context);
          if (resp) {
            SnackbarHelper.showSuccess(
              context,
              description: "Your appointment has been successfully scheduled",
            );
          }
        }
      } catch (e) {
        if (context.mounted) {
          DialogHelper.hideLoading(context);
          SnackbarHelper.showError(context, description: e.toString());
        }
      }
    }
  }

  String statusReview(double rating) {
    if (rating == 5) {
      return "excellent";
    } else if (rating >= 4) {
      return "good";
    } else if (rating >= 3) {
      return "average";
    } else if (rating >= 2) {
      return "bad";
    } else if (rating == 0) {
      return "no reviews yet";
    } else {
      return "very Bad";
    }
  }

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }
}
