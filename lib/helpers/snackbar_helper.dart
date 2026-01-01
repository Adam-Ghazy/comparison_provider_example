import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';

class SnackbarHelper {
  static showError(BuildContext context, {required String description}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Text("😢 "),
            Expanded(child: Text(description)),
          ],
        ),
        backgroundColor: AppColors.dangerColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        dismissDirection: DismissDirection.horizontal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        margin: const EdgeInsets.all(12),
        action: SnackBarAction(
          label: 'CLOSE',
          textColor: AppColors.whiteColor,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  static showSuccess(BuildContext context, {required String description}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Text("👌 "),
            Expanded(child: Text(description)),
          ],
        ),
        backgroundColor: AppColors.successColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        dismissDirection: DismissDirection.horizontal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        margin: const EdgeInsets.all(12),
        action: SnackBarAction(
          label: 'CLOSE',
          textColor: AppColors.whiteColor,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  static showInfo(BuildContext context, {required String description}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Text("ℹ️ "),
            Expanded(child: Text(description)),
          ],
        ),
        backgroundColor: AppColors.infoColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        dismissDirection: DismissDirection.horizontal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        margin: const EdgeInsets.all(12),
        action: SnackBarAction(
          label: 'CLOSE',
          textColor: AppColors.whiteColor,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }
}
