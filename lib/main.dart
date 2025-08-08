import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:recipe/core/storage/shared_pref_utils.dart';
import 'package:recipe/core/utils/app_loader.dart';
import 'package:recipe/feature/recipe_app.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefUtils.init();
  await Loader.instance.init();
  await SharedPrefUtils.saveDeviceModel();
  await SharedPrefUtils.saveAppVersion();
  orientations();
  await ScreenUtil.ensureScreenSize();

  runApp(const MyApp());
}

void orientations() {
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}
