import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';

class CustomPrimaryButton extends StatelessWidget {
  const CustomPrimaryButton({
    super.key,
    this.width,
    required this.onPress,
    required this.text,
    this.icon,
    this.bgColor,
  });

  final double? width;
  final IconData? icon;
  final Function() onPress;
  final String text;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(backgroundColor: bgColor),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) const Icon(Icons.add),
            if (icon != null) SizedBox(width: Sizes.s6),
            Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.labelMedium!.copyWith(color: AppColors.whiteColor),
            ),
          ],
        ),
      ),
    );
  }
}
