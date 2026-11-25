import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Helpers {
  static successToast(String msg) {
    // Cancel any toast still showing/queued so this one replaces it
    // immediately instead of stacking behind it.
    Fluttertoast.cancel();
    Fluttertoast.showToast(
        msg: msg,
        // LENGTH_SHORT = 2s on Android; timeInSecForIosWeb = 2s on iOS/Web.
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 2,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0);
  }
}
