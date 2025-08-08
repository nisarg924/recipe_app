import 'dart:async';

import 'package:flutter/material.dart';
import 'package:recipe/core/basic_features.dart';
import 'package:recipe/core/widgets/custom_button.dart';

import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _buildSplashScreen(),
    );
  }

  Widget _buildSplashScreen() {
    return Stack(
      children: [
        backgroundImage(),
        splashCenterContent(),
      ],
    );
  }

  Widget backgroundImage() {
    return Image.asset(
      ImageAsset.splashBackground,
      height: MediaQuery.of(context).size.height,
      fit: BoxFit.fitHeight,
    );
  }

  Widget splashCenterContent() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.w54,),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
        titleSplashContent(),
        bottomSplashContent(),
      ]),
    );
  }

  Widget titleSplashContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          ImageAsset.recipeHat,
          height: Dimensions.h80,
          width: Dimensions.w80,
        ),
        Dimensions.h10.verticalHeight,
        Text(AppString.moreThanHundredRecipe,style:fontStyleBold18),
      ],
    );
  }

  Widget bottomSplashContent() {
    return SizedBox(
      width: Dimensions.w275,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Dimensions.h100.verticalHeight,
          Text(AppString.get,style: fontStyleSemiBold50.copyWith(height: 1.2),),
          Text(AppString.cooking,style: fontStyleSemiBold50,),
          Dimensions.h20.verticalHeight,
          Text(AppString.simpleWayToFindRecipe,style: fontStyleRegular16,),
          Dimensions.h60.verticalHeight,
          CustomButton(onPressed: navigateToHome,bgColor: ColorConst.primaryColorLight, text: AppString.startCooking, icon: Icons.arrow_forward),
        ],
      ),
    );
  }

  Future<void> navigateToHome() async {
    await navigateToPageAndRemoveAllPage(HomeScreen());
  }
}
