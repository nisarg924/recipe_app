import 'package:intl/intl.dart';
import 'package:recipe/core/utils/logger_util.dart';

// import 'package:timeago/timeago.dart' as timeago;
import '../utils/extension.dart';
import 'app_string.dart';

class AppDateFormats {
  static const String DATE_FORMAT_SERVER = "yyyy-MM-DDTHH:mm:ss.SSSSSSZ";
  static const String DATE_FORMAT_SERVER2 = "yyyy-MM-DDTHH:mm:ss";
  static const String DATE_FORMAT_MMMM_DD_YYYY = "MMMM dd, yyyy";
  static const String DATE_FORMAT_MMM_DD = "MMM dd";
  static const String DATE_FORMAT_YYYY_MM_SS_HH_MM_SS = "yyyy-MM-dd HH:mm:ss";

  static const String DATE_FORMAT_DD_MM_YYYY = "dd/MM/yyyy";
  static const String DATE_FORMAT_DD_MM_YYYY_DES = "dd-MM-yyyy";
  static const String DATE_FORMAT_DD_M_YYYY = "dd/M/yyyy";
  static const String DATE_FORMAT_YYYY_MM_DD = "yyyy-MM-dd";
  static const String DATE_FORMAT_MMM_YYYY = "MMMM yyyy";
  static const String DATE_FORMAT_DD_MMM = "dd MMM";
  static const String DATE_FORMAT_DD = "dd";
  static const String DATE_FORMAT_MMM = "MMM";

  // static const String DATE_FORMAT_H_MM_A = "h:mm a";
  static const String DATE_FORMAT_HH_MM_ss_A = "hh:mm:ss a";
  static const String DATE_FORMAT_HH_MM_SS = "HH:mm:ss";
  static const String DATE_FORMAT_HH_MM = "HH:mm";
  static const String DATE_FORMAT_EE = "EE";
}

// String dateToAgoFormat(String dateTime, String inputFormat) {
//   DateTime tempDate = DateTime.now();
//   if (dateTime.isNotEmpty) {
//     tempDate = DateFormat(inputFormat).parse(dateTime);
//   }
//   return timeago.format(tempDate);
// }

String getCurrentDate() {
  return DateFormat(AppDateFormats.DATE_FORMAT_YYYY_MM_DD)
      .format(DateTime.now());
}

String getCurrentTime() {
  return DateFormat(AppDateFormats.DATE_FORMAT_HH_MM).format(DateTime.now());
}

String getDaysName(String dateTime, inputFormat) {
  DateTime inputDate = DateTime.now();
  if (dateTime.isNotNullOrEmpty()) {
    inputDate = DateFormat(inputFormat).parse(dateTime);
  }
  return DateFormat('EEE').format(inputDate);
}

String changeDateFormat(
    String? dateTime, String inputFormat, String outputFormat) {
  DateTime inputDate = DateTime.now();
  if (dateTime.isNotNullOrEmpty()) {
    inputDate = DateFormat(inputFormat).parse(dateTime!);
  }
  return DateFormat(outputFormat).format(inputDate);
}

String changeTimeFormat(
    String? dateTime, String inputFormat, String outputFormat) {
  if (dateTime.isNotNullOrEmpty()) {
    var inputDate = DateFormat(inputFormat).parse(dateTime!);
    return DateFormat(outputFormat).format(inputDate);
  }
  return "";
}

bool showTimer(val) {
  return DateTime.now().compareTo(
          DateFormat(AppDateFormats.DATE_FORMAT_DD_MM_YYYY).parse(val)) ==
      -1;
}

bool checkCurrentDate(val) {
  return DateTime.now().compareTo(
          DateFormat(AppDateFormats.DATE_FORMAT_DD_MM_YYYY).parse(val)) >
      0;
}

// String getSlotDate(val) {
//   var currentDate = DateTime.now();
//   var tp = DateFormat(AppDateFormats.DATE_FORMAT_DD_MM_YYYY_DES);
//   if (tp.format(currentDate) == tp.format(val)) {
//     return AppString.today;
//   }
//   return DateFormat(AppDateFormats.DATE_FORMAT_EE).format(val);
// }

String HHMM(String? val) {
  if (val.isNotNullOrEmpty() && val != null) {
    var inputFormat = DateFormat(AppDateFormats.DATE_FORMAT_HH_MM_SS);
    var invoiceDates = inputFormat.parse(val);
    var outputFormat = DateFormat(AppDateFormats.DATE_FORMAT_HH_MM_ss_A);
    return outputFormat.format(invoiceDates);
  }
  return "";
}

String HHMMFromDateTime(val) {
  if (val != null) {
    var outputFormat = DateFormat(AppDateFormats.DATE_FORMAT_HH_MM_ss_A);
    return outputFormat.format(val);
  }
  return "";
}

String getOrderDetailsDateFormat(val) {
  var utc = DateTime.parse(val);

  var inputFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

  var invoiceDates = inputFormat.parse(utc.toLocal().toString(), true);
  var outputFormat = DateFormat('dd/MM/yy, HH:MM ');
  var invoiceDate = outputFormat.format(invoiceDates);
  return invoiceDate;
}
