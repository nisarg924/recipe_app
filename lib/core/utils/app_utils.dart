import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:recipe/core/basic_features.dart';

import '../navigation_key/global_key.dart';
import '../storage/shared_pref_utils.dart';
import 'logger_util.dart';

class AppUtils {
  AppUtils._();

  static final instance = AppUtils._();

  double bottomPadding(BuildContext context) {
    // print("bottomPadding    ${buttonHeight(context)}");
    return buttonHeight(context) + (MediaQuery.of(context).padding.bottom * .7);
  }

  double buttonHeight(BuildContext context) {
    // print("AppBar().preferredSize.height    ${AppBar().preferredSize.height}");
    return AppBar().preferredSize.height;
  }

  // static String formatTimeOfDay(TimeOfDay time, {String pattern = 'h:mm a'}) {
  //   final now = DateTime.now();
  //   final dateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
  //   return DateFormat(pattern).format(dateTime);
  // }

  // static LinearGradient commonGradient() {
  //   return LinearGradient(
  //     begin: Alignment.topCenter,
  //     end: Alignment.bottomCenter,
  //     colors: [
  //       ColorConst.gradientYellowColor,
  //       ColorConst.primaryColor,
  //       ColorConst.primaryColor,
  //       ColorConst.primaryColor,
  //       ColorConst.primaryColor,
  //       ColorConst.primaryColor,
  //     ],
  //   );
  // }

  /// Quotes screen 1 perfect
  // gradient: RadialGradient(
  //   colors: [Color(0xFFF8DD5B), Color(0xFFFAA41E)],
  //   stops: [0.1, 0.5],
  //   center: Alignment(0.5, 0.0), // Approximates 105% 50%
  //   radius: 2.0,
  //   tileMode: TileMode.clamp,
  // ),
  // image: DecorationImage(image: AssetImage(ImageAsset.mainBg)),
  /// Quotes screen 2 perfect
  // gradient: RadialGradient(
  //   colors: [Color(0xFFF8DD5B), Color(0xFF8DC63F)],
  //   stops: [0.1, 0.5],
  //   center: Alignment(0.5, 0.0), // Approximates 105% 50%
  //   radius: 2.5,
  //   tileMode: TileMode.clamp,
  // ),
  // image: DecorationImage(image: AssetImage(ImageAsset.mainBg)),

  // static RadialGradient morningQuotesGradient() {
  //   return RadialGradient(
  //     colors: [ColorConst.gradientYellowColor, ColorConst.gradientOrangeColor],
  //     stops: [0.1, 0.5],
  //     center: Alignment(0.5, 0.0),
  //     radius: 2.0,
  //     tileMode: TileMode.clamp,
  //   );
  // }
  //
  // static RadialGradient afternoonQuotesGradient() {
  //   return RadialGradient(
  //     colors: [ColorConst.gradientYellowColor, ColorConst.gradientGreenColor],
  //     stops: [0.1, 0.5],
  //     center: Alignment(0.5, 0.0),
  //     radius: 2.5,
  //     tileMode: TileMode.clamp,
  //   );
  // }
  //
  // static RadialGradient eveningQuotesGradient() {
  //   return RadialGradient(
  //     colors: [ColorConst.primaryColor, ColorConst.gradientBlueColor],
  //     stops: [0.1, 0.5],
  //     center: Alignment(0.5, 0.0),
  //     radius: 2.3,
  //     tileMode: TileMode.clamp,
  //   );
  // }

  Future<Uint8List> getBytesFromAsset(String assetName, String color) async {
    final data = await rootBundle.load(assetName);
    final codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetHeight: Dimensions.h50.toInt(),
      targetWidth: Dimensions.h40.toInt(),
    );
    final frame = await codec.getNextFrame();
    final img = frame.image;
    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);
    final Paint p1 = Paint();
    canvas.save();
    canvas.drawImage(img, Offset.zero, p1);
    final picture = pictureRecorder.endRecording();
    final image = await picture.toImage(img.width, img.height);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }
}

// Future<void> showCupertinoTimePickerDialog(BuildContext context) async {
//   TimeOfDay? tempSelectedTime = TimeOfDay.now();
//
//   final TimeOfDay? picked = await showDialog<TimeOfDay>(
//     context: context,
//     builder: (context) {
//       return AlertDialog(
//         content: SizedBox(
//           height: Dimensions.h200,
//           child: StatefulBuilder(
//             builder: (context, setState) {
//               return CupertinoDatePicker(
//                 mode: CupertinoDatePickerMode.time,
//                 initialDateTime: DateTime.now(),
//                 onDateTimeChanged: (DateTime newDateTime) {
//                   tempSelectedTime = TimeOfDay.fromDateTime(newDateTime);
//                 },
//               );
//             },
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text(AppString.cancel, style: TextStyle(color: ColorConst.blackColor)),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, tempSelectedTime),
//             child: Text(AppString.ok, style: TextStyle(color: ColorConst.blackColor)),
//           ),
//         ],
//       );
//     },
//   );
//
//   if (picked != null) {
//     selectedTimeNotifier.value = picked;
//
//     final now = DateTime.now();
//     final selectedDateTime = DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
//     notifyTimeController.text = DateFormat('h:mm a').format(selectedDateTime);
//   }
// }

Future<TimeOfDay?> showTimePickerDialog({
  required BuildContext context,
  TimeOfDay? initialTime,
  String? title,
  String cancelText = AppString.cancel,
  String confirmText = AppString.ok,
  Color? cancelTextColor,
  Color? confirmTextColor,
  double? dialogHeight,
}) async {
  TimeOfDay? tempSelectedTime = initialTime ?? TimeOfDay.now();

  final TimeOfDay? picked = await showDialog<TimeOfDay>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(title ?? AppString.selectTimeCapital, style: context.fontStyleBold16),
        backgroundColor: ColorConst.whiteColor,
        content: SizedBox(
          height: dialogHeight ?? Dimensions.h200,
          child: StatefulBuilder(
            builder: (context, setState) {
              return CupertinoDatePicker(
                mode: CupertinoDatePickerMode.time,
                initialDateTime: DateTime(
                  DateTime.now().year,
                  DateTime.now().month,
                  DateTime.now().day,
                  tempSelectedTime!.hour,
                  tempSelectedTime!.minute,
                ),
                onDateTimeChanged: (DateTime newDateTime) {
                  tempSelectedTime = TimeOfDay.fromDateTime(newDateTime);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(cancelText, style: TextStyle(color: cancelTextColor ?? ColorConst.textRedColor)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, tempSelectedTime),
            child: Text(confirmText, style: TextStyle(color: confirmTextColor ?? ColorConst.textBlueColor)),
          ),
        ],
      );
    },
  );

  return picked;
}

Future showPermissionDialog({
  String? title,
  String? content,
  String? cancelText,
  Function? noFunction,
  String? yesText,
  Function? yesFunction,
}) {
  return showCupertinoDialog(
    context: GlobalVariable.appContext,
    builder: (context) => Theme(
      data: ThemeData.light(),
      child: CupertinoAlertDialog(
        title: Text(title!, style: fontStyleMedium16),
        content: Text(content!, style: fontStyleRegular12),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text(cancelText!, style: fontStyleMedium16),
            onPressed: () => noFunction!(),
          ),
          CupertinoDialogAction(
            child: Text(yesText!, style: fontStyleMedium16),
            onPressed: () => yesFunction!(),
          ),
        ],
      ),
    ),
  );
}

Future showLogoutDialog({
  String? title,
  String? content,
  String? cancelText,
  Function? noFunction,
  String? yesText,
  Function? yesFunction,
}) {
  return Platform.isAndroid
      ? showDialog(
          context: GlobalVariable.appContext,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.r12)),
              title: Text(title ?? "", style: context.fontStyleSemiBold16),
              content: Text(content ?? "", style: context.fontStyleMedium13),
              actions: [
                InkWell(
                  onTap: () {
                    if (noFunction != null) {
                      noFunction();
                    }
                  },
                  child: Text(cancelText ?? "", style: context.fontStyleMedium14Red),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      if (yesFunction != null) {
                        yesFunction();
                      }
                    },
                    child: Text(yesText ?? "", style: context.fontStyleMedium14),
                  ),
                ),
              ],
            );
          },
        )
      : showCupertinoDialog(
          context: GlobalVariable.appContext,
          builder: (context) => Theme(
            data: ThemeData(colorScheme: Theme.of(context).colorScheme),
            child: CupertinoAlertDialog(
              title: Text(title!, style: context.fontStyleMedium16),
              content: Text(content!, style: context.fontStyleRegular12),
              actions: <Widget>[
                CupertinoDialogAction(
                  child: Text(cancelText!, style: context.fontStyleMedium14Red),
                  onPressed: () => noFunction!(),
                ),
                CupertinoDialogAction(
                  child: Text(yesText!, style: context.fontStyleMedium14),
                  onPressed: () => yesFunction!(),
                ),
              ],
            ),
          ),
        );
}

Future showCustomDialog({required Widget widget}) {
  return showDialog(
    context: GlobalVariable.appContext,
    builder: (context) {
      return AlertDialog(
        content: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: Dimensions.h300),
          // color: context.containerColor,
          // height: Dimensions.h300,
          child: Center(child: widget),
        ),
        actions: [
          GestureDetector(
            child: Text("Ok", style: context.fontStyleMedium14),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
}

Future showCustomDialog2({required Widget widget}) {
  return showDialog(
    context: GlobalVariable.appContext,
    builder: (context) {
      return AlertDialog(
        content: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: Dimensions.h300),
          // color: context.containerColor,
          // height: Dimensions.h300,
          child: Center(child: widget),
        ),
      );
    },
  );
}

// Future versionUpdates(
//     {required BuildContext context, required bool isUpdateAvailable}) {
//   return showDialog(
//     context: context,
//     builder: (context) {
//       return AlertDialog(
//         shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
//         title: const Text(AppString.versionUpdate),
//         content: isUpdateAvailable
//             ? const Text(AppString.versionUpdateDes)
//             : Row(
//                 mainAxisSize: MainAxisSize.max,
//                 children: [
//                   Image.asset(ImageAsset.icAnswerTick,
//                       height: Dimensions.h24, width: Dimensions.w24),
//                   SizedBox(
//                     width: Dimensions.w5,
//                   ),
//                   const Text(AppString.upToDateDes),
//                 ],
//               ),
//         actions: isUpdateAvailable
//             ? <Widget>[
//                 TextButton(
//                     onPressed: () => Navigator.pop(context),
//                     child: const Text(AppString.later)),
//                 TextButton(
//                     onPressed: () async {
//                       Navigator.pop(context);
//                       OpenStore.instance
//                           .open(androidAppBundleId: Const.instance.packageName);
//                     },
//                     child: const Text(AppString.updateNow)),
//               ]
//             : [],
//       );
//     },
//   );
// }

Future imageSelectionDialog({
  required BuildContext context,
  required Function selectedFile,
  bool withCrop = false,
  double aspectRatio = 1.0 / 1.0,
}) {
  FocusScope.of(context).requestFocus(FocusNode());

  return showDialog(
    context: context,
    builder: (BuildContext ctx) {
      return SimpleDialog(
        backgroundColor: Colors.white,
        title: Text(AppString.selectImagePickerType, style: fontStyleSemiBold15),
        //    content: new Text("Select images picker type.",style:TextStyle(fontSize: 18.0,color: Colors.white,fontWeight: FontWeight.bold),),
        children: <Widget>[
          SimpleDialogOption(
            child: Text(AppString.camera, style: fontStyleMedium13),
            onPressed: () async {
              Navigator.pop(context);
              final canUseStorage = await Permission.camera.status;
              if (canUseStorage.isGranted) {
                XFile? imageFile = await ImagePicker().pickImage(source: ImageSource.camera);
                if (imageFile != null) {
                  if (withCrop) {
                    // Future.delayed(const Duration(milliseconds: 200), () {
                    //   Navigator.push(
                    //       GlobalVariable.navigatorKey.currentContext!,
                    //       MaterialPageRoute(
                    //           builder: (context) => ImageCropperWidgets(
                    //                 imageFile: File(imageFile.path),
                    //                 aspectRatio: aspectRatio,
                    //               ),),).then((value) async {
                    //     File compsImg =
                    //         await Const.getCompressionImage(value.path);
                    //     await selectedFile(compsImg);
                    //   },);
                    // },);
                    File compsImg = await Const.getCompressionImage(imageFile.path);
                    await selectedFile(compsImg);
                  } else {
                    File compsImg = await Const.getCompressionImage(imageFile.path);
                    await selectedFile(compsImg);
                  }

                  // File compsImg =
                  //     await Const.getCompressionImage(imageFile.path);
                  // selectedFile(compsImg);
                }
              } else if (canUseStorage.isDenied || canUseStorage.isPermanentlyDenied) {
                if (SharedPrefUtils.getFirstPermissionCamera() == false) {
                  await Permission.camera.request().then((value) async {
                    if (value.isGranted) {
                      XFile? imageFile = await ImagePicker().pickImage(source: ImageSource.camera);
                      if (imageFile != null) {
                        if (withCrop) {
                          // Future.delayed(const Duration(milliseconds: 200), () {
                          //   Navigator.push(
                          //       GlobalVariable.navigatorKey.currentContext!,
                          //       MaterialPageRoute(
                          //           builder: (context) => ImageCropperWidgets(
                          //                 imageFile: File(imageFile.path),
                          //                 aspectRatio: aspectRatio,
                          //               ))).then((value) async {
                          //     File compsImg =
                          //         await Const.getCompressionImage(value.path);
                          //     await selectedFile(compsImg);
                          //   });
                          // });
                          File compsImg = await Const.getCompressionImage(imageFile.path);
                          await selectedFile(compsImg);
                        } else {
                          File compsImg = await Const.getCompressionImage(imageFile.path);
                          await selectedFile(compsImg);
                        }

                        // File compsImg =
                        //     await Const.getCompressionImage(imageFile.path);
                        // selectedFile(compsImg);
                      }
                    }
                  });
                }

                if (SharedPrefUtils.getFirstPermissionCamera()) {
                  showPermissionDialog(
                    noFunction: () {
                      Navigator.pop(GlobalVariable.appContext);
                    },
                    cancelText: AppString.permissionCancel,
                    yesText: AppString.permissionSetting,
                    content: AppString.cameraPermissionDesc,
                    title: AppString.cameraPermission,
                    yesFunction: () {
                      Navigator.pop(GlobalVariable.appContext);
                      openAppSettings();
                    },
                  );
                }

                if (kDebugMode) {
                  print(" Permission.camera.isPermanentlyDenied===> ${await Permission.camera.isPermanentlyDenied}");
                }
              }
              SharedPrefUtils.setFirstPermissionCamera(true);
            },
          ),
          SimpleDialogOption(
            child: Text(AppString.gallery, style: fontStyleMedium13),
            onPressed: () async {
              Navigator.pop(context);
              final canUseStorage = await Permission.photos.status;
              int version = 21;
              if (Platform.isAndroid) {
                var androidInfo = await DeviceInfoPlugin().androidInfo;
                version = androidInfo.version.sdkInt;
              }
              if (canUseStorage.isGranted || (Platform.isAndroid)) {
                XFile? imageFile = await ImagePicker().pickImage(source: ImageSource.gallery);
                if (imageFile != null) {
                  if (withCrop) {
                    // Future.delayed(const Duration(milliseconds: 100), () {
                    //   Navigator.push(
                    //       GlobalVariable.navigatorKey.currentContext!,
                    //       MaterialPageRoute(
                    //           builder: (context) => ImageCropperWidgets(
                    //                 imageFile: File(imageFile.path),
                    //                 aspectRatio: aspectRatio,
                    //               ))).then((value) async {
                    //     File compsImg =
                    //         await Const.getCompressionImage(value.path);
                    //     await selectedFile(compsImg);
                    //   });
                    // });
                    File compsImg = await Const.getCompressionImage(imageFile.path);
                    await selectedFile(compsImg);
                  } else {
                    File compsImg = await Const.getCompressionImage(imageFile.path);
                    await selectedFile(compsImg);
                  }
                }
              } else if (canUseStorage.isDenied || canUseStorage.isPermanentlyDenied || canUseStorage.isLimited) {
                if (SharedPrefUtils.getFirstPermissionPhoto() == false) {
                  await Permission.photos.request().then((value) async {
                    if (value.isGranted) {
                      XFile? imageFile = await ImagePicker().pickImage(source: ImageSource.gallery);
                      if (imageFile != null) {
                        if (withCrop) {
                          // Future.delayed(const Duration(milliseconds: 100), () {
                          //   Navigator.push(
                          //       GlobalVariable.navigatorKey.currentContext!,
                          //       MaterialPageRoute(
                          //           builder: (context) => ImageCropperWidgets(
                          //                 imageFile: File(imageFile.path),
                          //                 aspectRatio: aspectRatio,
                          //               ))).then((value) async {
                          //     File compsImg =
                          //         await Const.getCompressionImage(value.path);
                          //     await selectedFile(compsImg);
                          //   });
                          // });
                          File compsImg = await Const.getCompressionImage(imageFile.path);
                          await selectedFile(compsImg);
                        } else {
                          File compsImg = await Const.getCompressionImage(imageFile.path);
                          await selectedFile(compsImg);
                        }

                        // File compsImg =
                        //     await Const.getCompressionImage(imageFile.path);
                        //
                        // await selectedFile(compsImg);
                      }
                    }
                  });
                }
                if (SharedPrefUtils.getFirstPermissionPhoto()) {
                  showPermissionDialog(
                    noFunction: () {
                      Navigator.pop(GlobalVariable.appContext);
                    },
                    cancelText: AppString.permissionCancel,
                    yesText: AppString.permissionSetting,
                    content: AppString.photoPermissionDesc,
                    title: AppString.photoPermission,
                    yesFunction: () {
                      Navigator.pop(GlobalVariable.appContext);
                      openAppSettings();
                    },
                  );
                }
              }
              SharedPrefUtils.setFirstPermissionPhoto(true);
            },
          ),
        ],
      );
    },
  );
}
//
// Future<void> _gotoCropImageScreen(imgFile) async {
//   var data = await navigateToPage(ImageCropperWidgets(imageFile: imgFile));
//   if (data != null) {
//
//   }
// }

Future<bool> requestCameraPermission() async {
  final camPermission = await Permission.camera.status;
  Completer<bool> result = Completer();
  if (camPermission.isGranted) {
    result.complete(true);
  } else {
    if (SharedPrefUtils.getFirstPermissionCamera() == false) {
      await Permission.camera.request().then((value) async {
        if (value.isGranted) {
          result.complete(true);
        }
      });
    } else {
      showPermissionDialog(
        noFunction: () {
          Navigator.pop(GlobalVariable.appContext);
          result.complete(false);
        },
        cancelText: AppString.permissionCancel,
        yesText: AppString.permissionSetting,
        content: AppString.cameraPermissionDesc,
        title: AppString.cameraPermission,
        yesFunction: () {
          Navigator.pop(GlobalVariable.appContext);
          openAppSettings();
          result.complete(false);
        },
      );
    }
    SharedPrefUtils.setFirstPermissionCamera(true);
  }
  return result.future;
}

Future<bool> requestImagePermission() async {
  int version = 21;
  if (Platform.isAndroid) {
    var androidInfo = await DeviceInfoPlugin().androidInfo;
    version = androidInfo.version.sdkInt;
  }
  if (Platform.isIOS || (Platform.isAndroid && version > 32)) {
    return true;
  }
  return false;
}

Future checkFileSaverPermission({required BuildContext context, required Function onChange}) async {
  final canUsePhotos = await Permission.photos.status;
  final canUseStorage = await Permission.storage.status;
  int version = 21;
  if (Platform.isAndroid) {
    var androidInfo = await DeviceInfoPlugin().androidInfo;
    version = androidInfo.version.sdkInt;
  }

  if (version > 32) {
    onChange(true);
  }

  if (Platform.isAndroid && version < 33) {
    if (canUseStorage.isGranted) {
      onChange(true);
    } else if (canUseStorage.isDenied || canUseStorage.isPermanentlyDenied || canUseStorage.isLimited) {
      if (SharedPrefUtils.getFirstPermissionStorage() == false) {
        await Permission.storage.request().then((value) async {
          if (value.isGranted) {
            onChange(true);
          }
        });
      }
      if (SharedPrefUtils.getFirstPermissionStorage()) {
        showPermissionDialog(
          noFunction: () {
            Navigator.pop(GlobalVariable.appContext);
          },
          cancelText: AppString.permissionCancel,
          yesText: AppString.permissionSetting,
          content: AppString.storagePermissionDesc,
          title: AppString.storagePermission,
          yesFunction: () {
            Navigator.pop(GlobalVariable.appContext);
            openAppSettings();
          },
        );
        onChange(false);
      }
    }
    SharedPrefUtils.setFirstPermissionStorage(true);
  } else {
    if (canUsePhotos.isGranted) {
      onChange(true);
    } else if (canUsePhotos.isDenied || canUsePhotos.isPermanentlyDenied || canUsePhotos.isLimited) {
      if (SharedPrefUtils.getFirstPermissionPhoto() == false) {
        await Permission.photos.request().then((value) async {
          if (value.isGranted) {
            onChange(true);
          }
        });
      }
      if (SharedPrefUtils.getFirstPermissionPhoto()) {
        showPermissionDialog(
          noFunction: () {
            Navigator.pop(GlobalVariable.appContext);
          },
          cancelText: AppString.permissionCancel,
          yesText: AppString.permissionSetting,
          content: AppString.photoPermissionDesc,
          title: AppString.photoPermission,
          yesFunction: () {
            Navigator.pop(GlobalVariable.appContext);
            openAppSettings();
          },
        );

        onChange(false);
      }
    }
    SharedPrefUtils.setFirstPermissionPhoto(true);
  }
}

Future getFileSaverPermission() async {
  final canUsePhotos = await Permission.photos.status;
  final canUseStorage = await Permission.storage.status;
  int version = 21;
  if (Platform.isAndroid) {
    var androidInfo = await DeviceInfoPlugin().androidInfo;
    version = androidInfo.version.sdkInt;
  }

  if (version > 32) {
    return true;
  }

  if (Platform.isAndroid && version < 33) {
    if (canUseStorage.isGranted) {
      return true;
    } else {
      return false;
    }
  } else {
    if (canUsePhotos.isGranted) {
      return true;
    } else {
      return false;
    }
  }
}

// Future getCurrentLocation({
//   required BuildContext context,
//   required Function onSuccess,
//   bool? getLocation = false,
// }) async {
//   Location location = Location();
//
//   final canUseLocation = await Permission.location.status;
//   if (canUseLocation.isGranted) {
//     logger.d(canUseLocation.isGranted);
//
//     if (await location.serviceEnabled()) {
//       onSuccess();
//       location.getLocation().then((value) {
//         // onSuccess(value.latitude ?? 0.0, value.longitude ?? 0.0)
//         SharedPrefUtils.setCurrentLatitude(value.latitude.toString());
//         SharedPrefUtils.setCurrentLongitude(value.longitude.toString());
//       });
//     } else {
//       location.requestService().then((value) {
//         if (value) {
//           onSuccess();
//           location.getLocation().then((value) {
//             SharedPrefUtils.setCurrentLatitude(value.latitude.toString());
//             SharedPrefUtils.setCurrentLongitude(value.longitude.toString());
//           });
//         }
//       });
//     }
//     logger.d(canUseLocation.isGranted);
//   } else if (canUseLocation.isDenied ||
//       canUseLocation.isPermanentlyDenied ||
//       canUseLocation.isLimited) {
//     if (SharedPrefUtils.getFirstPermissionLocation() == false) {
//       await Permission.location.request().then((value) async {
//         if (value.isGranted) {
//           if (await location.serviceEnabled()) {
//             onSuccess();
//             location.getLocation().then((value) {
//               SharedPrefUtils.setCurrentLatitude(value.latitude.toString());
//               SharedPrefUtils.setCurrentLongitude(value.longitude.toString());
//             });
//           } else {
//             location.requestService().then((value) {
//               if (value) {
//                 onSuccess();
//                 location.getLocation().then((value) {
//                   SharedPrefUtils.setCurrentLatitude(value.latitude.toString());
//                   SharedPrefUtils.setCurrentLongitude(
//                       value.longitude.toString());
//                 });
//               }
//             });
//           }
//         }
//       });
//     }
//     if (SharedPrefUtils.getFirstPermissionLocation()) {
//       showPermissionDialog(
//         noFunction: () {
//           Navigator.pop(GlobalVariable.navigatorKey.currentContext!);
//         },
//         cancelText: AppString.permissionCancel,
//         yesText: AppString.permissionSetting,
//         content: AppString.locationPermissionDesc,
//         title: AppString.locationPermission,
//         yesFunction: () {
//           Navigator.pop(GlobalVariable.navigatorKey.currentContext!);
//           openAppSettings();
//         },
//       );
//     }
//   }
//   SharedPrefUtils.setFirstPermissionLocation(true);
// }

Future showCupertinoActionDialog({
  BuildContext? context,
  String? title,
  String? content,
  String? cancelText,
  Function? noFunction,
  String? yesText,
  Function? yesFunction,
}) {
  return showCupertinoDialog(
    context: context!,
    builder: (context) => Theme(
      data: ThemeData.light(),
      child: CupertinoAlertDialog(
        title: Text(title!, style: fontStyleSemiBold17.apply(fontFamily: FontAsset.gotham)),
        content: Text(content!, style: fontStyleRegular13.apply(fontFamily: FontAsset.gotham)),
        actions: [
          CupertinoDialogAction(
            onPressed: () {
              yesFunction!();
            },
            child: Text(
              yesText!,
              style: fontStyleMedium17.apply(color: ColorConst.dialogRedColor, fontFamily: FontAsset.gotham),
            ),
          ),
          CupertinoDialogAction(
            onPressed: () {
              noFunction!();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                cancelText!,
                style: fontStyleMedium17.apply(color: ColorConst.blueColor, fontFamily: FontAsset.gotham),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
