import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:recipe/core/basic_features.dart';

class NewRecipeCard extends StatelessWidget {
  const NewRecipeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
        children: [
    Container(
    decoration: BoxDecoration(
    color: ColorConst.whiteColor,
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
          offset: Offset(2, -2),
          blurRadius: Dimensions.r4,
          spreadRadius: Dimensions.r2,
        )
        ]
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text("Steak with tomato"),
    RatingBar.builder(
    initialRating: 3,
    minRating: 1,
    direction: Axis.horizontal,
    allowHalfRating: true,
    itemCount: 5,
    itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
    itemBuilder: (context, _) => Icon(
    Icons.star,
    color: Colors.amber,
    ),
    onRatingUpdate: (rating) {
    print(rating);
    },),
    ],
    ),
    ),
    ],
    );
  }
}
