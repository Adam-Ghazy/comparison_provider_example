// ignore_for_file: prefer_const_constructors

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';

class CustomImageNetwork extends StatelessWidget {
  final String path;
  final BoxFit fit;
  final double? height;
  final double? width;
  final Color? bg;
  final Alignment alignment;
  const CustomImageNetwork({
    super.key,
    this.fit = BoxFit.contain,
    required this.path,
    this.height,
    this.width,
    this.alignment = Alignment.center,
    this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: height,
      width: width,
      fit: fit,
      imageUrl: path,
      alignment: alignment,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: imageProvider, fit: fit),
        ),
      ),
      placeholderFadeInDuration: Duration(milliseconds: 500),
      placeholder: (context, url) =>
          Container(color: bg ?? AppColors.outlineColor),
      errorWidget: (context, url, error) =>
          Center(child: Icon(IconlyLight.info_circle)),
    );
  }
}
