// To parse this JSON data, do
//
//     final versionDataModel = versionDataModelFromJson(jsonString);

import 'dart:convert';

VersionDataModel versionDataModelFromJson(String str) => VersionDataModel.fromJson(json.decode(str));

String versionDataModelToJson(VersionDataModel data) => json.encode(data.toJson());

class VersionDataModel {
    bool success;
    String androidVersion;
    String iosVersion;

    VersionDataModel({
        required this.success,
        required this.androidVersion,
        required this.iosVersion,
    });

    factory VersionDataModel.fromJson(Map<String, dynamic> json) => VersionDataModel(
        success: json["success"],
        androidVersion: json["android_version"],
        iosVersion: json["ios_version"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "android_version": androidVersion,
        "ios_version": iosVersion,
    };
}
