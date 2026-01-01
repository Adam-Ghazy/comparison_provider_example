import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/widgets/custom_primary_button.dart';

class DialogHelper {
  static showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 40, 0, 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Theme.of(context).platform == TargetPlatform.iOS
                    ? const CupertinoActivityIndicator(
                        radius: 20,
                        color: AppColors.primaryColor,
                      )
                    : const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation(
                            AppColors.primaryColor,
                          ),
                        ),
                      ),
                const SizedBox(height: 30),
                Text(
                  "Mohon Tunggu...",
                  style: Theme.of(context).textTheme.labelMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static hideLoading(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  // Not strictly used in visible files, but good to keep signature compatible
  static showLoadingSync(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 40, 0, 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Theme.of(context).platform == TargetPlatform.iOS
                    ? const CupertinoActivityIndicator(
                        radius: 20,
                        color: AppColors.primaryColor,
                      )
                    : const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation(
                            AppColors.primaryColor,
                          ),
                        ),
                      ),
                const SizedBox(height: 30),
                Text(
                  "Mohon Tunggu...\nSedang Menyinkronkan Data",
                  style: Theme.of(context).textTheme.labelMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showInfo(
    BuildContext context, {
    required String title,
    required String desc,
    IconData? icon,
    Widget? image,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    if (image != null) ...[image, const SizedBox(height: 12)],
                    if (icon != null) ...[
                      Icon(icon, color: AppColors.successColor, size: 36),
                      const SizedBox(height: 12),
                    ],
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      desc,
                      style: Theme.of(context).textTheme.labelMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s16,
                  vertical: Sizes.s12,
                ),
                child: CustomPrimaryButton(
                  onPress: () => Navigator.pop(context),
                  text: "Oke",
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static showConfirmation(
    BuildContext context, {
    required String title,
    required String desc,
    required VoidCallback onCancel,
    required VoidCallback onAllow,
    required String cancelLabel,
    required String allowLabel,
    IconData? icon,
    bool canBack = true,
  }) {
    showDialog(
      context: context,
      barrierDismissible: !canBack,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            return canBack;
          },
          child: Dialog(
            backgroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (icon != null) ...[
                        Icon(
                          icon,
                          color: Theme.of(context).colorScheme.primary,
                          size: 36,
                        ),
                        const SizedBox(height: 12),
                      ],
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        desc,
                        style: Theme.of(context).textTheme.labelSmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const Divider(indent: 0, height: 0),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onCancel,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: AppColors.whiteColor,
                          elevation: 0,
                          backgroundColor: AppColors.whiteColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          cancelLabel,
                          style: Theme.of(context).textTheme.labelMedium!
                              .copyWith(
                                color: Theme.of(context).colorScheme.error,
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 46,
                      child: VerticalDivider(width: 0),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onAllow,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: AppColors.whiteColor,
                          elevation: 0,
                          backgroundColor: AppColors.whiteColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          allowLabel,
                          style: Theme.of(context).textTheme.labelMedium!
                              .copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
