import 'package:flutter/material.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';

class CustomFormInput extends StatelessWidget {
  const CustomFormInput({
    super.key,
    required this.label,
    required this.hintText,
    required this.keyboardType,
    required this.textInputAction,
    required this.controller,
    this.validator,
    this.enable = true,
    this.readOnly = false,
    this.onTap,
    this.maxLines,
    this.prefixIcon,
    this.suffixIcon,
  });

  final String label;
  final String hintText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool enable;
  final bool readOnly;
  final Function()? onTap;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall),
        SizedBox(height: Sizes.s8),
        TextFormField(
          onTap: onTap,
          enabled: enable,
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          readOnly: readOnly,
          style: theme.textTheme.labelSmall,
          decoration: InputDecoration(
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            fillColor: !enable ? AppColors.outlineColor : AppColors.whiteColor,
            filled: true,
            hintText: hintText,
            hintStyle: theme.textTheme.labelSmall!.copyWith(
              color: theme.colorScheme.inverseSurface,
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
