//import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../navigation_key/global_key.dart';

// Future<dynamic> navigateToPageAndRemoveAllPage(Widget routePage, {Widget? currentWidget}) {
// return Navigator.of(
//   GlobalVariable.appContext,
// ).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => routePage), (route) => false);

/*pushAndRemoveUntil(
        EnterExitRoute(exitPage: currentWidget, enterPage: routePage),
        (Route<dynamic> route) => false);*/
// }

Future<dynamic> navigateToPageAndRemoveAllPage(Widget routePage, {Widget? currentWidget}) {
  try {
    FocusManager.instance.primaryFocus?.unfocus();
  } catch (e, s) {
    // FirebaseCrashlytics.instance.recordError(e, s);
  }

  return Navigator.of(GlobalVariable.appContext).pushAndRemoveUntil(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => routePage,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    ),
    (Route<dynamic> route) => false,
  );
}

Future<dynamic> navigateToPage(Widget routePage, {Widget? currentWidget}) {
  try {
    FocusManager.instance.primaryFocus!.unfocus();
  } catch (e, s) {
    //  FirebaseCrashlytics.instance.recordError(e, s);
  }
  // return Navigator.push(GlobalVariable.appContext, CupertinoPageRoute(builder: (context) => routePage));
  return Navigator.push(
    GlobalVariable.appContext,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => routePage,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300), // optional
    ),
  );
}

Future<dynamic> navigateWithMaterialToPage(Widget routePage, {Widget? currentWidget}) {
  try {
    FocusManager.instance.primaryFocus!.unfocus();
  } catch (e, s) {
    //  FirebaseCrashlytics.instance.recordError(e, s);
  }
  return Navigator.push(GlobalVariable.appContext, MaterialPageRoute(builder: (context) => routePage));
}

Future<dynamic> navigateToPageAndRemoveCurrentPage(Widget routePage, {Widget? currentWidget}) {
  return Navigator.pushReplacement(GlobalVariable.appContext, CupertinoPageRoute(builder: (context) => routePage));
  /*return Navigator.of(context).pushReplacement(
    EnterExitRoute(exitPage: currentWidget!, enterPage: routePage),
  );*/
}

class EnterExitRoute extends PageRouteBuilder {
  final Widget? enterPage;
  final Widget? exitPage;

  EnterExitRoute({this.exitPage, this.enterPage})
    : super(
        pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) =>
            enterPage!,
        transitionsBuilder:
            (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) =>
                Stack(
                  children: <Widget>[
                    SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.0, 0.0),
                        end: const Offset(-1.0, 0.0),
                      ).animate(animation),
                      child: exitPage,
                    ),
                    SlideTransition(
                      position: Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero).animate(animation),
                      child: enterPage,
                    ),
                  ],
                ),
      );
}
