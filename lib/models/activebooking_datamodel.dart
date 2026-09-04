import 'package:punnyam/common/Helper/type_converter.dart';

class ActivebookingDatamodel {
  bool? status;
  List<Data>? data;

  ActivebookingDatamodel({this.status, this.data});

  ActivebookingDatamodel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? poojaName;
  int? poojaCount;
  int? totalRate;
  String? date;
  String? billTime;
  String? customerName;
  String? starName;
  String? dietyName;

  Data(
      {this.poojaName,
      this.poojaCount,
      this.totalRate,
      this.date,
      this.billTime,
      this.customerName,
      this.starName,
      this.dietyName});

  Data.fromJson(Map<String, dynamic> json) {
    poojaName = json['pooja_name'];
    poojaCount = TypeConverter.toInt(json['pooja_count']);
    totalRate = TypeConverter.toInt(json['total_rate']);
    date = json['date'];
    billTime = json['bill_time'];
    customerName = json['customer_name'];
    starName = json['star_name'];
    dietyName = json['diety_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pooja_name'] = poojaName;
    data['pooja_count'] = poojaCount;
    data['total_rate'] = totalRate;
    data['date'] = date;
    data['bill_time'] = billTime;
    data['customer_name'] = customerName;
    data['star_name'] = starName;
    data['diety_name'] = dietyName;
    return data;
  }
}
