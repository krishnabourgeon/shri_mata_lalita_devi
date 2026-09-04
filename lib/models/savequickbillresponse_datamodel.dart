class SavequickbillDatamodel {
  bool? status;
  Summarys? summary;
  List<Detail>? details;
  String? message;

  SavequickbillDatamodel(
      {this.status, this.summary, this.details, this.message});

  SavequickbillDatamodel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    summary =
        json['summary'] != null ? Summarys.fromJson(json['summary']) : null;
    if (json['details'] != null) {
      details = <Detail>[];
      json['details'].forEach((v) {
        details!.add(Detail.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (summary != null) {
      data['summary'] = summary!.toJson();
    }
    if (details != null) {
      data['details'] = details!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class Summarys {
  int? id;
  String? name;
  String? billDate;
  String? mode;
  String? total;
  String? recvAmt;

  Summarys(
      {this.id, this.name, this.billDate, this.mode, this.total, this.recvAmt});

  Summarys.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    billDate = json['bill_date'];
    mode = json['mode'];
    total = json['total'];
    recvAmt = json['recv_amt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['bill_date'] = billDate;
    data['mode'] = mode;
    data['total'] = total;
    data['recv_amt'] = recvAmt;
    return data;
  }
}

class Detail {
  String? pooja;
  String? qty;
  String? rate;
  String? amount;

  Detail({this.pooja, this.qty, this.rate, this.amount});

  Detail.fromJson(Map<String, dynamic> json) {
    pooja = json['pooja'];
    qty = json['qty'];
    rate = json['rate'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pooja'] = pooja;
    data['qty'] = qty;
    data['rate'] = rate;
    data['amount'] = amount;
    return data;
  }
}
