import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:recipe/core/utils/extension.dart';

import '../../core/constants/app_image.dart';
import '../../core/constants/color_const.dart';
import '../../core/constants/dimensions.dart';
import '../../core/utils/style.dart';
import '../navigation_key/global_key.dart';

class CustomAppBar extends AppBar {
  CustomAppBar.drawerActionAppBar({
    super.key,
    required String title,
    required BuildContext context,
    required Function actionOnpress,
    double? elevation,
    bool showAction = true,
  }) : super(
         elevation: elevation ?? 1,
         centerTitle: true,
         backgroundColor: ColorConst.appbarColor,
         leading: Builder(
           builder: (BuildContext context) {
             return InkWell(
               child: Padding(
                 padding: EdgeInsets.only(left: Dimensions.w3, top: 17, bottom: 17),
                 child: Image.asset(ImageAsset.icMenu, height: Dimensions.w19, width: Dimensions.w26),
               ),
               onTap: () {
                 Scaffold.of(context).openDrawer();
               },
             );
           },
         ),
       );

  CustomAppBar.backActionAppBar({
    super.key,
    required String title,
    double elevation = 0,
    Color? bgColor,
    TextStyle? textStyle,
    bool showLeading = true,
    bool whiteStatusBarText = false,
    Function? backPress,
    bool centerTitle = true,
    bool isRoundBackArrow = false,
    List<Widget>? actions,
  }) : super(
         elevation: elevation,
         automaticallyImplyLeading: false,
         backgroundColor: bgColor ?? ColorConst.primaryColor,
         titleSpacing: 0,
         centerTitle: centerTitle,
         systemOverlayStyle: whiteStatusBarText ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
         leadingWidth: 0,
         title: Container(
           color: Colors.transparent,
           padding: EdgeInsets.symmetric(vertical: Dimensions.h3, horizontal: Dimensions.w10),
           child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               showLeading
                   ? InkWell(
                       child: isRoundBackArrow
                           ? Image.asset(ImageAsset.icBack, height: Dimensions.w40, width: Dimensions.w40)
                           : Padding(
                               padding: EdgeInsets.all(Dimensions.w8),
                               child: Image.asset(
                                 ImageAsset.icBack,
                                 height: Dimensions.w18,
                                 width: Dimensions.w20,
                                 color: ColorConst.blackColor,
                               ),
                             ),
                       onTap: () {
                         if (backPress != null) {
                           backPress();
                           return;
                         }
                         Navigator.pop(GlobalVariable.appContext);
                       },
                     )
                   : SizedBox(width: Dimensions.w45),
               Center(child: Text(title, style: textStyle ?? GlobalVariable.appContext.fontStyleSemiBoldDarkBlue18)),
               SizedBox(width: Dimensions.w30),
             ],
           ),
         ),
         actions: actions,
       );

  CustomAppBar.dashboardAppBar({
    super.key,
    required String title,
    required String subTitle,
    double elevation = 0,
    Color? bgColor,
    bool showLeading = true,
    bool whiteStatusBarText = false,
    Function? backPress,
    bool centerTitle = false,
    bool isRoundBackArrow = false,
    List<Widget>? actions,
  }) : super(
         elevation: elevation,
         automaticallyImplyLeading: false,
         backgroundColor: bgColor ?? ColorConst.primaryColor,
         titleSpacing: 0,
         centerTitle: centerTitle,
         systemOverlayStyle: whiteStatusBarText ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
         leadingWidth: 0,
         toolbarHeight: Dimensions.h70,
         title: Container(
           color: Colors.transparent,
           padding: EdgeInsets.symmetric(vertical: Dimensions.h20, horizontal: Dimensions.h20),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(title, style: GlobalVariable.appContext.fontStyleSemiBold22White),
               Text(subTitle, style: GlobalVariable.appContext.fontStyleMedium14GreyAppbar),
             ],
           ),
         ),
         actions: actions,
       );

  CustomAppBar.backAppBarPendingOrderList({
    super.key,
    required String title,
    double elevation = 2,
    Color? bgColor,
    bool showLeading = true,
    Function? backPress,
    bool centerTitle = true,
    bool isRoundBackArrow = true,
    List<Widget>? actions,
  }) : super(
         elevation: elevation,
         automaticallyImplyLeading: false,
         toolbarHeight: Dimensions.h60,
         backgroundColor: Colors.white,
         titleSpacing: 0,
         centerTitle: centerTitle,
         systemOverlayStyle: SystemUiOverlayStyle.dark,
         leadingWidth: 0,
         title: Container(
           color: Colors.transparent,
           padding: EdgeInsets.symmetric(vertical: Dimensions.h3, horizontal: Dimensions.w10),
           child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               InkWell(
                 child: isRoundBackArrow
                     ? Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: Image.asset(ImageAsset.icBackArrowRound, height: Dimensions.w45, width: Dimensions.w45),
                       )
                     : Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: Image.asset(ImageAsset.icBackArrow, height: Dimensions.w20, width: Dimensions.w20),
                       ),
                 onTap: () {
                   if (backPress != null) {
                     backPress();
                     return;
                   }
                   Navigator.pop(GlobalVariable.appContext);
                 },
               ),
               Center(
                 child: Column(
                   children: [
                     Text(title, style: fontStyleSemiBold16),
                     const SizedBox(height: 3),
                     Text("07/07/2023", style: fontStyleMedium14),
                   ],
                 ),
               ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: SizedBox(width: Dimensions.w45),
               ),
             ],
           ),
         ),
         actions: actions,
       );

  CustomAppBar.homeAppBar({
    super.key,
    required String title,
    String? vehicleInfo,
    required String userImage,
    Color? backgroundColor,
    required Function actionOnpress,
    required Function userOnPress,
    Function? backPress,
    double elevation = 2,
    bool showLeading = false,
    bool centerTitle = true,
  }) : super(
         elevation: elevation,
         centerTitle: centerTitle,
         toolbarHeight: Dimensions.h60,
         backgroundColor: Colors.white,
         systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
         leadingWidth: 0,
         title: Row(
           children: [
             GestureDetector(
               onTap: () {
                 userOnPress();
               },
               child: CircleAvatar(radius: Dimensions.r24, child: Image.asset(userImage)),
             ),
             SizedBox(width: Dimensions.w10),
             Expanded(
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Text(title, maxLines: 1, softWrap: true, overflow: TextOverflow.ellipsis, style: fontStyleBold18),
                   const SizedBox(height: 3),
                   Text(
                     vehicleInfo ?? "",
                     maxLines: 1,
                     softWrap: true,
                     overflow: TextOverflow.ellipsis,
                     style: fontStyleSemiBold12.copyWith(color: ColorConst.textGreyColor),
                   ),
                 ],
               ),
             ),
           ],
         ),
         actions: [
           InkWell(
             onTap: () {
               actionOnpress();
             },
             child: Padding(
               padding: EdgeInsets.only(right: Dimensions.commonPaddingForScreen),
               child: Stack(
                 alignment: Alignment.centerRight,
                 children: [
                   Center(
                     child: Image.asset(ImageAsset.icNotification, height: Dimensions.w21, width: Dimensions.w21),
                   ),
                 ],
               ),
             ),
           ),
         ],
       );

  CustomAppBar.rowAppBar({super.key, double elevation = 1, required Widget row})
    : super(elevation: elevation, title: row, centerTitle: true, automaticallyImplyLeading: false);

  CustomAppBar.backFilterAppBar({
    super.key,
    required String title,
    required BuildContext context,
    required Function actionOnpress,
    double? elevation,
    bool showAction = true,
    applyFilter = false,
    Widget? filterWidget,
    Function? backPress,
    bool centerTitle = true,
  }) : super(
         elevation: elevation ?? 1,
         centerTitle: centerTitle,
         systemOverlayStyle: SystemUiOverlayStyle.dark,
         backgroundColor: ColorConst.appbarColor,
         leading: InkWell(
           child: Padding(
             padding: EdgeInsets.only(left: Dimensions.w3),
             child: const Icon(Icons.arrow_back_ios, color: ColorConst.blackColor),
           ),
           onTap: () {
             if (backPress != null) {
               backPress();
               return;
             }
             Navigator.pop(context);
           },
         ),
         title: Text(title, style: fontStyleSemiBold17.apply(color: ColorConst.whiteColor)),
         actions: [
           Visibility(
             visible: showAction,
             child: InkWell(
               onTap: () {
                 actionOnpress();
               },
               child: Padding(
                 padding: EdgeInsets.only(right: Dimensions.commonPaddingForScreen),
                 child: Stack(
                   alignment: Alignment.centerRight,
                   children: [
                     Center(
                       child: Image.asset(ImageAsset.icFilter, height: Dimensions.w21, width: Dimensions.w21),
                     ),
                     filterWidget ?? const SizedBox.shrink(),
                   ],
                 ),
               ),
             ),
             // child: FilterIcon(isApplyFilter: true),
           ),
         ],
       );

  CustomAppBar.chatAppBar({
    super.key,
    required String title,
    des,
    img,
    required Function titleOnPress,
    required BuildContext context,
  }) : super(
         elevation: 1,
         backgroundColor: ColorConst.appbarColor,
         leadingWidth: 25,
         leading: InkWell(
           child: Padding(
             padding: EdgeInsets.only(left: Dimensions.w15),
             child: const Icon(Icons.arrow_back_ios, color: ColorConst.blackColor),
           ),
           onTap: () => {Navigator.pop(context)},
         ),
         title: InkWell(
           onTap: () {
             titleOnPress();
           },
           child: Row(
             children: [
               Container(
                 height: Dimensions.w35,
                 width: Dimensions.w35,
                 child: img,
               ),
               SizedBox(width: Dimensions.w10),
               Expanded(
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(title, style: fontStyleMedium16.apply(color: ColorConst.whiteColor)),
                     Text(
                       des,
                       maxLines: 1,
                       softWrap: true,
                       overflow: TextOverflow.ellipsis,
                       style: fontStyleRegular14.apply(color: ColorConst.whiteColor),
                     ),
                   ],
                 ),
               ),
             ],
           ),
         ),
       );

  CustomAppBar.blankAppbar({
    double? height,
    SystemUiOverlayStyle? systemUiOverlayStyle,
    Color? backgroundColor,
    super.key,
  }) : super(
         toolbarHeight: height ?? 0,
         automaticallyImplyLeading: false,
         elevation: 0,
         centerTitle: true,
         backgroundColor: backgroundColor,
         systemOverlayStyle: systemUiOverlayStyle,
       );

  CustomAppBar.locationSearchAppBar({
    super.key,
    required String title,
    required BuildContext context,
    double? elevation,
    Function? actionOnpress,
    Function? currentLocationPress,
    bool showAction = false,
    bool leading = false,
    Function? onChangedText,
  }) : super(
         toolbarHeight: Dimensions.w50,
         elevation: elevation ?? 1,
         centerTitle: true,
         backgroundColor: ColorConst.blackColor,
         leadingWidth: Dimensions.w35,
         leading: InkWell(
           onTap: () {
             Navigator.pop(context);
           },
           child: Padding(
             padding: EdgeInsets.only(left: Dimensions.w3),
             child: const Icon(Icons.arrow_back_ios_new_rounded, color: ColorConst.blackColor),
           ),
         ),
         title: Text(title, style: fontStyleSemiBold17.apply(color: ColorConst.whiteColor)),
         bottom: AppBar(
           automaticallyImplyLeading: false,
           backgroundColor: ColorConst.blackColor,
           title: Container(
             decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(Dimensions.r5)),
             width: double.infinity,
             height: Dimensions.w40,
             child: Center(
               child: TextField(
                 style: fontStyleMedium14,
                 onChanged: (vals) {
                   onChangedText!(vals);
                 },
                 decoration: InputDecoration(
                   fillColor: Colors.transparent,
                   focusedBorder: InputBorder.none,
                   filled: true,
                   contentPadding: const EdgeInsets.symmetric(vertical: 0.0),
                   prefixIconConstraints: BoxConstraints(minHeight: Dimensions.w24, minWidth: Dimensions.w24),
                   suffixIconConstraints: BoxConstraints(minHeight: Dimensions.w24, minWidth: Dimensions.w24),
                   // hintText: AppString.login,
                   hintStyle: fontStyleSemiBold14_.apply(color: ColorConst.hintColor),
                   prefixIcon: Padding(
                     padding: EdgeInsets.only(left: Dimensions.w10, right: Dimensions.w10),
                     child: Icon(Icons.search, size: Dimensions.w18),
                   ),
                 ),
               ),
             ),
           ),
         ),
       );

  CustomAppBar.searchAppbar({
    super.key,
    Function? backPress,
    Function? onSearch,
    double? elevation,
    String? hintText,
    // required TextEditingController textEditingController,
    bool centerTitle = true,
  }) : super(
         elevation: elevation ?? 1,
         centerTitle: centerTitle,
         systemOverlayStyle: SystemUiOverlayStyle.dark,
         automaticallyImplyLeading: false,
         title: Row(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             InkWell(
               child: Padding(
                 padding: EdgeInsets.only(left: Dimensions.w3),
                 child: const Icon(Icons.arrow_back_ios, color: ColorConst.blackColor),
               ),
               onTap: () {
                 if (backPress != null) {
                   backPress();
                   return;
                 }
               },
             ),
             Expanded(
               child: SizedBox(
                 height: Dimensions.h40,
                 child: Padding(
                   padding: EdgeInsets.symmetric(vertical: Dimensions.h5),
                   child: null,
                 ),
               ),
               // child: TextField(
               //   // controller: textEditingController,
               //   textInputAction: TextInputAction.search,
               //   autofocus: true,
               //   onChanged: (value) {
               //     if (onSearch != null) {
               //       onSearch();
               //     }
               //   },
               //   style: CustomTextStyle.instance.semiBold15
               //       .copyWith(color: ColorConst.whiteColor),
               //   textAlignVertical: TextAlignVertical.center,
               //   keyboardType: TextInputType.number,
               //   // ignore: prefer_const_constructors
               //   decoration: InputDecoration(
               //     isDense: true,
               //     // hintText: AppString.enterFormId,
               //     hintStyle: CustomTextStyle.instance.regular12
               //         .copyWith(color: ColorConst.whiteColor),
               //     border: InputBorder.none,
               //   ),
               // ),
             ),
           ],
         ),
       );

  CustomAppBar.appIconSearchbar({
    super.key,
    Function? onSearchTap,
    Function? onNotificationTap,
    Function? onSearchBackPress,
    String? hintText,
    double elevation = 1,
    required ValueNotifier<bool> showSearchBar,
  }) : super(
         elevation: elevation ?? 1,
         centerTitle: true,
         systemOverlayStyle: SystemUiOverlayStyle.dark,
         title: ValueListenableBuilder<bool>(
           valueListenable: showSearchBar,
           builder: (context, showSearch, _) {
             return showSearch
                 ? Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       GestureDetector(
                         child: Padding(
                           padding: EdgeInsets.only(left: Dimensions.w3),
                           child: const Icon(Icons.arrow_back_ios, color: ColorConst.blackColor),
                         ),
                         onTap: () {
                           showSearchBar.value = false;
                           if (onSearchBackPress != null) {
                             onSearchBackPress();
                           }
                           return;
                         },
                       ),
                       Expanded(
                         child: SizedBox(
                           height: Dimensions.h40,
                           child: Padding(
                             padding: EdgeInsets.symmetric(vertical: Dimensions.h5),
                             child: null,
                           ),
                         ),
                       ),
                     ],
                   )
                 : Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       Padding(
                         padding: EdgeInsets.only(left: Dimensions.w5),
                         child: Image.asset(ImageAsset.icAppName, height: Dimensions.h27),
                       ),
                       const Spacer(),
                       GestureDetector(
                         onTap: () {
                           if (onNotificationTap != null) {
                             onNotificationTap();
                           }
                         },
                         child: Padding(
                           padding: EdgeInsets.only(right: Dimensions.w15),
                           child: Center(
                             child: Image.asset(
                               ImageAsset.icNotification,
                               height: Dimensions.h20,
                               width: Dimensions.w20,
                             ),
                           ),
                         ),
                       ),
                       Padding(
                         padding: EdgeInsets.only(right: Dimensions.w15),
                         child: GestureDetector(
                           onTap: () {
                             if (onSearchTap != null) {
                               onSearchTap();
                             }
                           },
                           child: Image.asset(ImageAsset.icSearch, height: Dimensions.h20, width: Dimensions.w20),
                         ),
                       ),
                     ],
                   );
           },
         ),
       );

  CustomAppBar.titleSearchAppBar({
    super.key,
    required String title,
    String? hintText,
    double elevation = 1,
    required ValueNotifier<bool> showSearchBar,
    Function? backPress,
    Function? onSearchBackPress,
    Function? onActionTap,
  }) : super(
         elevation: elevation,
         centerTitle: true,
         systemOverlayStyle: SystemUiOverlayStyle.dark,
         automaticallyImplyLeading: false,
         title: ValueListenableBuilder<bool>(
           valueListenable: showSearchBar,
           builder: (context, showSearch, _) {
             return Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 GestureDetector(
                   child: Padding(
                     padding: EdgeInsets.only(left: Dimensions.w3),
                     child: const Icon(Icons.arrow_back_ios, color: ColorConst.blackColor),
                   ),
                   onTap: () {
                     if (showSearchBar.value == false && backPress != null) {
                       backPress();
                       return;
                     } else if (showSearchBar.value) {
                       showSearchBar.value = false;
                       if (onSearchBackPress != null) {
                         onSearchBackPress();
                       }
                       return;
                     }
                     Navigator.pop(GlobalVariable.appContext);
                   },
                 ),
                 Expanded(
                   child: !showSearch
                       ? Center(child: Text(title, style: fontStyleSemiBold18))
                       : SizedBox(
                           height: Dimensions.h40,
                           child: Padding(
                             padding: EdgeInsets.symmetric(vertical: Dimensions.h5),
                             child: null,
                           ),
                         ),
                 ),
               ],
             );
           },
         ),
         actions: [
           ValueListenableBuilder<bool>(
             valueListenable: showSearchBar,
             builder: (context, showSearch, _) {
               return showSearch
                   ? const SizedBox.shrink()
                   : Padding(
                       padding: EdgeInsets.only(right: Dimensions.w15),
                       child: GestureDetector(
                         onTap: () {
                           showSearchBar.value = true;
                           if (onActionTap != null) {
                             onActionTap();
                           }
                         },
                         child: Image.asset(ImageAsset.icSearch, height: Dimensions.h20, width: Dimensions.w20),
                       ),
                     );
             },
           ),
         ],
       );

  CustomAppBar.authAppBar({super.key, double? height, required BuildContext context})
    : super(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: height ?? 0,
        systemOverlayStyle: context.darkSystemUIStyle,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [ColorConst.textGradientYellowColor, ColorConst.textGradientYellowColor],
            ),
          ),
        ),
      );

  CustomAppBar.splashAppBar({super.key, double? height, required BuildContext context})
    : super(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: height ?? 5,
        systemOverlayStyle: context.lightSystemUIStyle,
      );

  CustomAppBar.quoteAppBar({super.key, double? height, required BuildContext context, List<Color>? gradientColors})
    : super(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: height ?? 0,
        systemOverlayStyle: context.darkSystemUIStyle,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors ?? const [ColorConst.textGradientOrangeColor, ColorConst.textGradientOrangeColor],
              begin: Alignment.topLeft,
              end: Alignment.topRight,
            ),
          ),
        ),
      );
  CustomAppBar.newHomeAppbar({super.key, double? height, required BuildContext context, List<Color>? gradientColors})
      : super(
    backgroundColor: Colors.transparent,
    elevation: 0,
    toolbarHeight: height ?? 0,
    // systemOverlayStyle: context.darkSystemUIStyle,
  );
}
