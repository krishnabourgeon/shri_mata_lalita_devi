import 'package:punnyam/common/Helper/type_converter.dart';

class SubpoojaResponse {
  bool? status;
  List<Data>? data;

  SubpoojaResponse({this.status, this.data});

  SubpoojaResponse.fromJson(Map<String, dynamic> json) {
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
  int? poojaId;
  String? name;
  String? nameMal;
  String? rate;
  int? rowCount;

  Data({this.poojaId, this.name, this.nameMal, this.rate, this.rowCount});

  Data.fromJson(Map<String, dynamic> json) {
    poojaId = TypeConverter.toInt(json['pooja_id']);
    name = json['name'];
    nameMal = json['name_mal'];
    rate = json['rate'];
    rowCount = TypeConverter.toInt(json['row_count']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pooja_id'] = poojaId;
    data['name'] = name;
    data['name_mal'] = nameMal;
    data['rate'] = rate;
    data['row_count'] = rowCount;
    return data;
  }
}
