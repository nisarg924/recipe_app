import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:recipe/feature/splash/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:recipe/core/basic_features.dart';

import '../core/navigation_key/global_key.dart';
import '../core/themes/dynamic.dart';
import '../core/themes/dynamic_themes.dart';
import '../core/utils/app_themes.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Timer? timer;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        child: MultiBlocProvider(
          providers: [
            BlocProvider<FontBloc>(create: (BuildContext context) => FontBloc()),
            BlocProvider<ThemesBloc>(create: (BuildContext context) => ThemesBloc()),
          ],
          child: BlocBuilder<ThemesBloc, ThemesState>(
            builder: (context, state) {
              final themeMap = AppThemes.appThemeData(state.fontStyle!);
              return GestureDetector(
                onTap: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                },
                child: MaterialApp(
                  locale: const Locale("en"),
                  builder: EasyLoading.init(
                    builder: (context, child) {
                      return MediaQuery(
                        data: MediaQuery.of(
                          context,
                        ).copyWith(textScaler: TextScaler.linear(state.fontHeight?.toDouble() ?? 1.0)),
                        child: child!,
                      );
                    },
                  ),
                  themeMode: ThemeMode.system,
                  // light & dark themes:
                  theme:      themeMap[AppTheme.lightTheme],
                  darkTheme:  themeMap[AppTheme.darkTheme],
                  navigatorKey: GlobalVariable.navigatorKey,
                  debugShowCheckedModeBanner: false,
                  title: AppString.appName,
                  routes: const <String, WidgetBuilder>{},
                  home: getRootWidget(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget getRootWidget() {
    return SplashScreen();
  }
}
