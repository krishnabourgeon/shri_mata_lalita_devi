import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

import 'network/app_config.dart';

class SharedPreferenceHelper {
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("token", token);
    AppConfig.accessToken = token;
    log("SAVED TOKEN : $token");
  }

  static Future<void> savename(String name) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("name", name);
    AppConfig.customerName = name;
    log("SAVED name : $name");
  }

  static Future<void> saveid(int? id) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("id", id!);
    AppConfig.id = id;
    log("SAVED ID : $id");
  }

  static Future<int> getid() async {
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt("id");
    log('id $id');

    AppConfig.id = id;
    return id!;
  }

  static Future<String> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("token") ?? "";
    log(token);

    AppConfig.accessToken = token;
    return token;
  }

  static Future<String> getname() async {
    final prefs = await SharedPreferences.getInstance();
    String name = prefs.getString("name") ?? "";
    log(name);

    AppConfig.customerName = name;
    return name;
  }

  static Future<void> clearWholeData() async {
    AppConfig.accessToken = null;
    AppConfig.customerName = null;
    final prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }
}
