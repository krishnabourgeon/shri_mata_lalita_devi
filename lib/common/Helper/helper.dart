import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class Helper {
  static Future<bool> isInternetAvailable(
      {bool enableToast = true, bool isplash = false}) async {
    try {
      final result = await InternetAddress.lookup('google.com');

      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      } else {
        if (enableToast) {
          showToast(isplash == true
              ? "No internet. Retrying in 30 seconds..."
              : "No Internet");
        }
        return false;
      }
    } on SocketException catch (_) {
      if (enableToast) {
        showToast(isplash == true
            ? "No internet. Retrying in 30 seconds..."
            : "No Internet");
      }
      return false;
    }
  }

  static void showToast(String? msg) {
    if (msg == null || msg == '' || msg == 'null') return;
    // Cancel any toast still showing/queued so this one replaces it
    // immediately instead of stacking behind it.
    Fluttertoast.cancel();
    Fluttertoast.showToast(
        msg: msg,
        // LENGTH_SHORT = 2s on Android; timeInSecForIosWeb = 2s on iOS/Web.
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 2,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 14.sp);
  }

  static String convertDate(String inputDate) {
    final inputFormat = DateFormat("yyyy-MM-dd");
    final outputFormat = DateFormat("dd-MM-yyyy");
    final dateTime = inputFormat.parse(inputDate);
    return outputFormat.format(dateTime);
  }
}
