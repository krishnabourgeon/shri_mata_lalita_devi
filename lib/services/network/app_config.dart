class AppConfig {
  static final AppConfig _instance = AppConfig._internal();
  factory AppConfig() => _instance;
  AppConfig._internal();

  static String baseUrl = "https://capp.templesoftware.in/";
  static String? accessToken;
  static int? id;
  static int? customerId;
  static String? customerName;
  static String? customerNumber;
  static String? settings;
  static String? iosversion = "1";
  static String? andversion = "1";
}
