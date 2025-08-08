import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../utils/navigation_manager.dart';
import 'color_const.dart';

Future<void> gotoScreen(Widget screen) async {
  var data = await navigateToPage(screen);
  if (data != null) {}
}

class Const {
  static InputFormatter inputFormatter = InputFormatter();
  static NavigationBarColor navigationBarColor = NavigationBarColor();
  static RegExpression regExpression = RegExpression();
  static DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
  static AndroidDeviceInfo? androidInfo;
  static IosDeviceInfo? iosInfo;
  static String platform = Platform.isAndroid ? "Android" : "iOS";
  static int pageItemCount10 = 20;
  static int pageItemCount1000 = 1000;

  static Future<void> config() async {
    if (Platform.isAndroid) {
      androidInfo = await deviceInfoPlugin.androidInfo;
    } else {
      iosInfo = await deviceInfoPlugin.iosInfo;
    }
  }

  static Future<void> openLink({required String link}) async {
    final Uri encodedURl = Uri.parse(link);

    if (await canLaunchUrl(encodedURl)) {
      await launchUrl(encodedURl, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $encodedURl';
    }
  }

  static String emailPattern =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

  static Pattern phonePattern = r'(^[0-9 ]*$)';

  static String getUniqueName() {
    var uuid = const Uuid();
    return uuid.v4();
  }

  static String getCurrentDateInYMDTHMS() {
    DateTime date = DateTime.now();
    DateFormat format = DateFormat("yyyy-MM-ddTHH:mm:ss");
    String formattedDate = format.format(date);
    return formattedDate;
  }

  static String convertDateTimeToMDYHMSA(String date) {
    DateTime dateTime = DateTime.parse(date);
    String formattedDate = DateFormat('M/d/yyyy h:mm:ss a').format(dateTime);
    return formattedDate;
  }

  static RegExp amountRegExp = RegExp(r'([.]*0)(?!.*\d)');

  //  RegExp amountRegExp = RegExp(r'.0');

  static bool validateEmail(String email) {
    return RegExp(emailPattern).hasMatch(email);
  }

  static void shareContent({String? title, String? desc}) {
    SharePlus.instance.share(ShareParams(title: title, text: desc));
  }

  static showToast(val) {
    Fluttertoast.showToast(
      msg: val,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: ColorConst.blackColor.withOpacity(0.7),
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static Future<File> getCompressionImage(filePath) async {
    int randomImageInt = Random().nextInt(100);

    final dir = await path_provider.getTemporaryDirectory();
    final targetPath = "${dir.absolute.path}/${randomImageInt.toString()}.jpg";

    XFile? result = await FlutterImageCompress.compressAndGetFile(filePath, targetPath, quality: 25);

    return File(result!.path);
  }

  static bool showTimer(val) {
    return DateTime.now().compareTo(DateFormat("yyyy-MM-dd").parse(val)) == -1;
  }

  static bool checkCurrentDate(val) {
    return DateTime.now().compareTo(DateFormat("dd/M/yyyy").parse(val)) > 0;
  }

  static Color? colorConvert(String? color) {
    if (color != null) {
      return Color(int.parse(color.replaceAll('#', '0xFF')));
    } else {
      return null;
    }
  }

  static final double maxShrinkForOpacity = 90.0;

  static final Duration animationDuration = Duration(milliseconds: 1000);

  static List<Color> morningAppbarGradient() {
    return [ColorConst.textGradientOrangeColor, ColorConst.textGradientOrangeColor];
  }

  static List<Color> afternoonAppbarGradient() {
    return [ColorConst.textGradientGreenColor, ColorConst.textGradientGreenColor];
  }

  static List<Color> eveningAppbarGradient() {
    return [ColorConst.textGradientBlueColor, ColorConst.textGradientBlueColor];
  }

  static DateTime? backButtonPressedTime;

  static Future<bool> showExitPopup(BuildContext context) async {
    DateTime currentTime = DateTime.now();

    //Statement 1 Or statement2

    bool backButton =
        backButtonPressedTime == null || currentTime.difference(backButtonPressedTime!) > const Duration(seconds: 3);

    if (backButton) {
      backButtonPressedTime = currentTime;
      Const.showToast('Press again to exit');
      return false;
    } else {
      SystemNavigator.pop();
      return true;
    }
  }

  static Future<void> launchMapUrl(lat, lang, placeName) async {
    Uri uri;

    if (Platform.isAndroid) {
      uri = Uri.parse("google.navigation:q=$lat,$lang&mode=d");
    } else {
      var params = {'ll': '$lat,$lang', 'q': placeName};

      uri = Uri.https('maps.apple.com', '/', params);
    }
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch ${uri.toString()}');
    }
  }
}

class NavigationBarColor {
  setNavigationColor(Color navColor) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(systemNavigationBarColor: navColor, systemNavigationBarDividerColor: navColor),
    );
  }
}

class InputFormatter {
  FilteringTextInputFormatter get number => FilteringTextInputFormatter.allow(RegExp(r"[0-9]"));
}

class RegExpression {
  RegExp phonePattern = RegExp(r'(^[0-9 ]*$)');
}

class FontAsset {
  static const String fontHeightSmall = "fontHeightSmall";
  static const String fontHeightNormal = "fontHeightNormal";
  static const String fontHeightLarge = "fontHeightLarge";

  static const String inter = "Inter";
  static const String dancing = "Dancing";
  static const String gotham = "Gotham";
  static const String quicksand = "Quicksand";
  static const String avenir = "Avenir";

  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;
}

class MyDivider extends StatelessWidget {
  final double height;
  final Color? dividerColor;

  const MyDivider({super.key, this.height = .5, this.dividerColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: height,
      decoration: BoxDecoration(color: dividerColor ?? Theme.of(context).dividerColor),
    );
  }
}
