import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    this.width,
    required this.onPress,
    required this.text,
    this.icon,
    this.color = AppColors.primaryColor,
  });

  final double? width;
  final IconData? icon;
  final Function() onPress;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width,
      child: OutlinedButton(
        onPressed: onPress,
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) Icon(icon!),
            if (icon != null) SizedBox(width: Sizes.s12),
            Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.labelMedium!.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
