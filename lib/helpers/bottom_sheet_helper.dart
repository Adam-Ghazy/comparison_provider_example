import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';

class BottomSheetHelper {
  static Future<void> showBottomSheet(
    BuildContext context, {
    required Widget child,
  }) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.colorScheme.onBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Sizes.s24)),
      ),
      builder: (context) {
        return Container(
          constraints: BoxConstraints(maxHeight: height * 0.9),
          width: width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: Sizes.s50,
                height: Sizes.s6,
                margin: EdgeInsets.symmetric(vertical: Sizes.s24),
                decoration: BoxDecoration(
                  color: theme.colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Flexible(child: child),
              SizedBox(height: Sizes.s48),
            ],
          ),
        );
      },
    );
  }
}
