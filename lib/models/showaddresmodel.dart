// To parse this JSON data, do
//
//     final showaddresmodel = showaddresmodelFromJson(jsonString);

import 'dart:convert';

Showaddresmodel showaddresmodelFromJson(String str) => Showaddresmodel.fromJson(json.decode(str));

String showaddresmodelToJson(Showaddresmodel data) => json.encode(data.toJson());

class Showaddresmodel {
    bool status;
    Data data;

    Showaddresmodel({
        required this.status,
        required this.data,
    });

    factory Showaddresmodel.fromJson(Map<String, dynamic> json) => Showaddresmodel(
        status: json["status"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": data.toJson(),
    };
}

class Data {
    int id;
    String customerId;
    dynamic ref1;
    dynamic ref2;
    dynamic ref3;
    dynamic referenceNo;
    String userType;
    String name;
    dynamic star;
    String house;
    String street;
    String post;
    String district;
    String state;
    String pincode;
    String mobile;
    String email;
    int status;
    dynamic ledId;
    String password;
    DateTime createdAt;
    DateTime updatedAt;
    String country;
    dynamic remarks;
    dynamic migrated;
    int parentId;

    Data({
        required this.id,
        required this.customerId,
        required this.ref1,
        required this.ref2,
        required this.ref3,
        required this.referenceNo,
        required this.userType,
        required this.name,
        required this.star,
        required this.house,
        required this.street,
        required this.post,
        required this.district,
        required this.state,
        required this.pincode,
        required this.mobile,
        required this.email,
        required this.status,
        required this.ledId,
        required this.password,
        required this.createdAt,
        required this.updatedAt,
        required this.country,
        required this.remarks,
        required this.migrated,
        required this.parentId,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        customerId: json["customer_id"],
        ref1: json["ref_1"],
        ref2: json["ref_2"],
        ref3: json["ref_3"],
        referenceNo: json["reference_no"],
        userType: json["user_type"],
        name: json["name"],
        star: json["star"],
        house: json["house"],
        street: json["street"],
        post: json["post"],
        district: json["district"],
        state: json["state"],
        pincode: json["pincode"],
        mobile: json["mobile"],
        email: json["email"],
        status: json["status"],
        ledId: json["led_id"],
        password: json["password"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        country: json["country"],
        remarks: json["remarks"],
        migrated: json["migrated"],
        parentId: json["parent_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "customer_id": customerId,
        "ref_1": ref1,
        "ref_2": ref2,
        "ref_3": ref3,
        "reference_no": referenceNo,
        "user_type": userType,
        "name": name,
        "star": star,
        "house": house,
        "street": street,
        "post": post,
        "district": district,
        "state": state,
        "pincode": pincode,
        "mobile": mobile,
        "email": email,
        "status": status,
        "led_id": ledId,
        "password": password,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "country": country,
        "remarks": remarks,
        "migrated": migrated,
        "parent_id": parentId,
    };
}
