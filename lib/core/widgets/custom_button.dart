import 'package:flutter/material.dart';
import 'package:recipe/core/basic_features.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onPressed, required this.text, required this.icon, this.height, this.width, this.bgColor});

  final VoidCallback onPressed;
  final String text;
  final IconData? icon;
  final double? height;
  final double? width;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.r10)),
          backgroundColor: bgColor,
          minimumSize: Size(
            width ?? double.infinity,
            height ?? Dimensions.h54,
          )),
      onPressed: onPressed,
      label: Text(
        text,
        style: fontStyleBold16,
      ),
      icon: Icon(
        icon,
        color: ColorConst.whiteColor,
      ),
      iconAlignment: IconAlignment.end,
    );
  }
}
