import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:recipe/core/basic_features.dart';

class ImageBox extends StatelessWidget {
  const ImageBox({super.key,this.image,this.bgColor, this.imageHeight, this.imageWidth, this.padding});

  final String? image;
  final Color? bgColor;
  final double? imageHeight;
  final double? imageWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height:
      Dimensions.h40,
      width: Dimensions.w40,
      decoration: BoxDecoration(
        color: bgColor??ColorConst.profileBgColor,
        borderRadius: BorderRadius.circular(Dimensions.r10),
      ),padding: padding,
      child: Image.asset(image??ImageAsset.dummyProfile,height: imageHeight,width: imageWidth,fit: BoxFit.fitHeight,),
    );
  }
}
