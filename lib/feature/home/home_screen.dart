import 'package:flutter/material.dart';
import 'package:recipe/core/basic_features.dart';
import 'package:recipe/core/widgets/custom_appbar.dart';
import 'package:recipe/core/widgets/image_box.dart';
import 'package:recipe/core/widgets/new_recipe_card.dart';
import 'package:recipe/core/widgets/recipe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.newHomeAppbar(context: context),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    return Column(
      children: [
        //profile title bar
        titleBar(),
        //search bar
        Dimensions.h20.verticalHeight,
        searchBar(),
        Dimensions.h25.verticalHeight,
        //filter raw
        filters(),
        Dimensions.h25.verticalHeight,
        //recipe listview
        recipeList(),
        //new recipe listview
        Dimensions.h20.verticalHeight,
        newRecipeText(),
        Dimensions.h5.verticalHeight,
        newRecipeList(),
      ],
    );
  }

  Widget titleBar() {
    final theme = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.w30, vertical: Dimensions.h20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //name and text
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.greetingText,
                style: fontStyleBold20.copyWith(color: theme.onSurface),
              ),
              Dimensions.h5.verticalHeight,
              Text(
                AppString.whatAreYouCookingToday,
                style: fontStyleRegular12.copyWith(color: ColorConst.hintColor),
              ),
            ],
          ),
          //profile image
          ImageBox(),
        ],
      ),
    );
  }

  Widget searchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.w30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: Dimensions.w255,
            height: Dimensions.h40,
            child: SearchBar(
              hintText: AppString.searchRecipe,
              hintStyle: WidgetStatePropertyAll(fontStyleRegular12.copyWith(color: ColorConst.borderColor)),
              textCapitalization: TextCapitalization.sentences,
              backgroundColor: WidgetStatePropertyAll(ColorConst.whiteColor),
              leading: Image.asset(
                ImageAsset.icSearch,
                height: Dimensions.h18,
                width: Dimensions.w18,
              ),
              elevation: WidgetStatePropertyAll(0.0),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(side: BorderSide(width: Dimensions.w1, color: ColorConst.borderColor), borderRadius: BorderRadius.circular(Dimensions.r10))),
            ),
          ),
          //Dimensions.w20.horizontalWidth,
          ImageBox(
            image: ImageAsset.icFilter,
            bgColor: ColorConst.primaryColorLight,
            imageHeight: Dimensions.h20,
            imageWidth: Dimensions.w20,
            padding: EdgeInsets.all(Dimensions.w10),
          ),
        ],
      ),
    );
  }

  Widget filters() {
    final List<String> filterList = ["All", "Indian", "Italian", "Chinese", "Mexican", "Asian", "French", "Japanese", "Thai", "Korean"];
    return SizedBox(
      height: Dimensions.h36,
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return Dimensions.w10.horizontalWidth;
        },
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.w30,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: filterList.length,
        itemBuilder: (context, index) {
          return FilterChip(
              backgroundColor: ColorConst.primaryColorLight,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.r10), side: BorderSide(style: BorderStyle.none)),
              label: Text(
                filterList[index],
                style: fontStyleBold12.copyWith(color: ColorConst.whiteColor),
              ),
              onSelected: (index) {});
        },
      ),
    );
  }

  Widget recipeList() {
    return SizedBox(
      height: Dimensions.h260,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.w30),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) {
          return Dimensions.w15.horizontalWidth;
        },
        itemBuilder: (context, index) {
          return RecipeCard();
        },
        itemCount: 5,
      ),
    );
  }

  Widget newRecipeText() {
    return Text("New Recipes");
  }

  Widget newRecipeList() {
    return SizedBox(
      height: Dimensions.h130,
      width: Dimensions.w255,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return NewRecipeCard();
          },
          separatorBuilder: (context, index) {
            return Dimensions.w15.horizontalWidth;
          },
          itemCount: 5),
    );
  }
}
