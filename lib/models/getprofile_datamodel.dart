import 'package:punnyam/common/Helper/type_converter.dart';

class ProfileDatamodel {
  bool? status;
  Data? data;

  ProfileDatamodel({this.status, this.data});

  ProfileDatamodel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? customerId;
  String? name;
  String? house;
  String? street;
  String? post;
  String? district;
  String? state;
  String? pincode;
  String? mobile;
  String? email;
  int? status;
  int? ledId;

  Data(
      {this.id,
      this.customerId,
      this.name,
      this.house,
      this.street,
      this.post,
      this.district,
      this.state,
      this.pincode,
      this.mobile,
      this.email,
      this.status,
      this.ledId});

  Data.fromJson(Map<String, dynamic> json) {
    id = TypeConverter.toInt(json['id']);
    customerId = json['customer_id'];
    name = json['name'];
    house = json['house'];
    street = json['street'];
    post = json['post'];
    district = json['district'];
    state = json['state'];
    pincode = json['pincode'];
    mobile = json['mobile'];
    email = json['email'];
    status = TypeConverter.toInt(json['status']);
    ledId = TypeConverter.toInt(json['led_id']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['customer_id'] = customerId;
    data['name'] = name;
    data['house'] = house;
    data['street'] = street;
    data['post'] = post;
    data['district'] = district;
    data['state'] = state;
    data['pincode'] = pincode;
    data['mobile'] = mobile;
    data['email'] = email;
    data['status'] = status;
    data['led_id'] = ledId;
    return data;
  }
}
