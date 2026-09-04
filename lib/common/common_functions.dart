import 'package:flutter/scheduler.dart';

class CommonFunctions {
  static void afterInit(Function function) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      function();
    });
  }

  static bool connect = false;
}
