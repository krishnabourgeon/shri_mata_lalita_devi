// To parse this JSON data, do
//
//     final forgotPasswordModel = forgotPasswordModelFromJson(jsonString);

import 'dart:convert';

ForgotPasswordModel forgotPasswordModelFromJson(String str) => ForgotPasswordModel.fromJson(json.decode(str));

String forgotPasswordModelToJson(ForgotPasswordModel data) => json.encode(data.toJson());

class ForgotPasswordModel {
    bool status;
    String message;

    ForgotPasswordModel({
        required this.status,
        required this.message,
    });

    factory ForgotPasswordModel.fromJson(Map<String, dynamic> json) => ForgotPasswordModel(
        status: json["status"] ?? false,
        message: json["message"] ?? '',
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
    };
}
