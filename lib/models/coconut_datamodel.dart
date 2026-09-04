class CoconutResponse {
  bool? status;
  List<Data>? data;

  CoconutResponse({this.status, this.data});

  CoconutResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        // ignore: unnecessary_new
        data!.add(new Data.fromJson(v));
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
    poojaId = json['pooja_id'];
    name = json['name'];
    nameMal = json['name_mal'];
    rate = json['rate'];
    rowCount = json['row_count'];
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
