// To parse this JSON data, do
//
//     final counterymodel = counterymodelFromJson(jsonString);

import 'dart:convert';

Counterymodel counterymodelFromJson(String str) => Counterymodel.fromJson(json.decode(str));

String counterymodelToJson(Counterymodel data) => json.encode(data.toJson());

class Counterymodel {
    bool status;
    List<String> data;

    Counterymodel({
        required this.status,
        required this.data,
    });

    factory Counterymodel.fromJson(Map<String, dynamic> json) => Counterymodel(
        status: json["status"],
        data: List<String>.from(json["data"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x)),
    };
}
