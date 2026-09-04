// To parse this JSON data, do
//
//     final postalchargesmodel = postalchargesmodelFromJson(jsonString);

import 'dart:convert';

Postalchargesmodel postalchargesmodelFromJson(String str) => Postalchargesmodel.fromJson(json.decode(str));

String postalchargesmodelToJson(Postalchargesmodel data) => json.encode(data.toJson());

class Postalchargesmodel {
    bool status;
    List<Datum> data;

    Postalchargesmodel({
        required this.status,
        required this.data,
    });

    factory Postalchargesmodel.fromJson(Map<String, dynamic> json) => Postalchargesmodel(
        status: json["status"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    String name;
    String value;
    int charge;

    Datum({
        required this.name,
        required this.value,
        required this.charge,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"],
        value: json["value"],
        charge: json["charge"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "value": value,
        "charge": charge,
    };
}
