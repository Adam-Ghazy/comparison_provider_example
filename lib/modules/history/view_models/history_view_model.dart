import 'package:flutter/material.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/helpers/snackbar_helper.dart';
import 'package:meet_dentist_app/modules/history/models/history_model.dart';
import 'package:meet_dentist_app/modules/history/repositorys/history_repository.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';

class HistoryViewModel extends ChangeNotifier {
  final UserMeModel? user = PreferenceService.getProfileMe();
  final HistoryRepository repository = HistoryRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<HistoryModel> _historyList = [];
  List<HistoryModel> get historyList => _historyList;

  HistoryViewModel() {
    getHistoryList();
  }

  Future<void> getHistoryList() async {
    _isLoading = true;
    notifyListeners();
    try {
      if (user?.id != null) {
        _historyList = await repository.getHistory(user!.id!);
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createReview(
    BuildContext context,
    double rating,
    String comment,
    String id,
  ) async {
    Navigator.pop(context); // Close any existing dialog (if needed)
    DialogHelper.showLoading(context);

    try {
      final resp = await repository.cretateReview({
        'rating': rating,
        'comment': comment,
        'user_id': user?.id,
        'user_name': user?.name,
        'user_photo': user?.photo,
      }, id);

      if (context.mounted) {
        DialogHelper.hideLoading(context);
        if (resp) {
          SnackbarHelper.showSuccess(
            context,
            description: "Your review has been successfully submitted",
          );
          // Refresh list to show updated status if needed, or just notify user
          getHistoryList();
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
