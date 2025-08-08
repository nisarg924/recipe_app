import 'package:flutter/material.dart';
import 'package:recipe/core/basic_features.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Dimensions.h240,
      width: Dimensions.w120,
      child: Stack(
        children: [
          Positioned(
            top: Dimensions.h55,
            child: Container(
              width: Dimensions.w120,
              padding: EdgeInsets.symmetric(horizontal: Dimensions.w10),

              decoration: BoxDecoration(color: ColorConst.borderColor,
                borderRadius: BorderRadius.all(Radius.circular(Dimensions.r10)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Dimensions.h70.verticalHeight,
                  Text("Classic Greek Salad",textAlign: TextAlign.center,),
                  Dimensions.h20.verticalHeight,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Time"),
                          Text("15 Mins"),
                        ],
                      ),
                      Icon(Icons.add),
                    ],
                  )
                ],
              ),
            )),
          Positioned(
            top: 0,
            left: Dimensions.w10,
            right: Dimensions.w10,
            child: ClipOval(
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                ImageAsset.dummyRecipe1,
              ),
            ),
          ),

        ],
      ),
    );
  }
}
