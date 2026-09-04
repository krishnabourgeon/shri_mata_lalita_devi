import 'package:flutter/foundation.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:punnyam/services/network/app_config.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/shared_preference_helper.dart';
import 'package:punnyam/models/error_response_model.dart';
import 'package:async/async.dart';

class BaseClient {
  static final BaseClient _instance = BaseClient._internal();
  factory BaseClient() => _instance;
  BaseClient._internal();
  static const int timeDuration = 20;
  static Future<String> get token async {
    return AppConfig.accessToken == null
        ? await SharedPreferenceHelper.getToken()
        : AppConfig.accessToken!;
  }

  static const String _appJson = 'application/json';
  static Map<String, String> commonHeaders = {
    'Content-Type': 'application/json',
    //HttpHeaders.contentTypeHeader: 'application/json',
  };
  //GET METHOD
  static Future<dynamic> get(String api,
      {Map<String, String>? map, bool isPublic = false}) async {
    String bearerToken = await token;
    String queryString = Uri(queryParameters: map ?? {}).query;
    // ignore: prefer_typing_uninitialized_variables
    var uri;
    if (map != null) {
      uri = Uri.parse('${AppConfig.baseUrl}$api?$queryString');
    } else {
      uri = Uri.parse(AppConfig.baseUrl + api);
    }
    bool check = await isInternetAvailable();
    if (check) {
      try {
        debugPrint('BaseClient GET Request to: $uri');
        var response = await http.get(
          uri,
          headers: {
            HttpHeaders.contentTypeHeader: _appJson,
            if (!isPublic)
              HttpHeaders.authorizationHeader: 'Bearer $bearerToken'
          },
        ).timeout(const Duration(seconds: timeDuration));
        return _processResponse(response);
      } on SocketException {
        return _errorResult('No Internet connection');
      } on TimeoutException {
        return _errorResult('API not responded in time');
      }
    }
    return _errorResult('No Internet connection', showToast: false);
  }

  //POST METHOD
  static Future<dynamic> post(String api,
      {dynamic body, bool isPublic = false}) async {
    String bearerToken = await token;
    var uri = Uri.parse(AppConfig.baseUrl + api);
    var payload = json.encode(body);
    bool check = await isInternetAvailable();
    if (check) {
      try {
        var response = await http.post(
          uri,
          body: payload,
          headers: {
            HttpHeaders.contentTypeHeader: _appJson,
            if (!isPublic)
              HttpHeaders.authorizationHeader: 'Bearer $bearerToken'
          },
        ).timeout(const Duration(seconds: timeDuration));
        return _processResponse(response);
      } on SocketException {
        return _errorResult('No Internet connection');
      } on TimeoutException {
        return _errorResult('API not responded in time');
      }
    }
    return _errorResult('No Internet connection', showToast: false);
  }

  //PUT METHOD
  static Future<dynamic> put(String api,
      {dynamic body, bool isPublic = false}) async {
    String bearerToken = await token;
    var uri = Uri.parse(AppConfig.baseUrl + api);
    var payload = json.encode(body);
    bool check = await isInternetAvailable();
    if (check) {
      try {
        var response = await http.put(
          uri,
          body: payload,
          headers: {
            HttpHeaders.contentTypeHeader: _appJson,
            if (!isPublic)
              HttpHeaders.authorizationHeader: 'Bearer $bearerToken'
          },
        ).timeout(const Duration(seconds: timeDuration));
        return _processResponse(response);
      } on SocketException {
        return _errorResult('No Internet connection');
      } on TimeoutException {
        return _errorResult('API not responded in time');
      }
    }
    return _errorResult('No Internet connection', showToast: false);
  }

  static Result _errorResult(String message, {bool showToast = true}) {
    if (showToast) Helpers.successToast(message);
    return Result.error(ErrorResponseModel(errorMessage: message));
  }

  static dynamic _processResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        // var responseJson = utf8.decode(response.bodyBytes);
        return Result.value(jsonDecode(response.body));
      case 201:
        // var responseJson = utf8.decode(response.bodyBytes);
        return Result.value(jsonDecode(response.body));
      case 400:
      case 401:
      case 403:
      case 422:
        final Map<String, dynamic> responseMap = jsonDecode(response.body);
        debugPrint("Raw Response Body: ${response.body}");
        Helpers.successToast(responseMap["message"] ?? "Error occurred");
        return Result.error(ErrorResponseModel.fromJson(responseMap));
      case 500:
      default:
        debugPrint(
            'Unexpected response ${response.statusCode} from ${response.request?.url}: ${response.body}');
        return _errorResult(
            'Something went wrong (code ${response.statusCode})');
    }
  }

  static Future<bool> isInternetAvailable({bool enableToast = true}) async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      } else {
        if (enableToast) Helpers.successToast("No Internet");
        return false;
      }
    } on SocketException catch (_) {
      if (enableToast) Helpers.successToast("No Internet");
      return false;
    }
  }
}
