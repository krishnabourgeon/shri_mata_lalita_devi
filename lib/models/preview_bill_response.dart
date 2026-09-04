import 'package:punnyam/common/Helper/type_converter.dart';
import 'package:punnyam/models/save_bill_body.dart';

class PreviewBillResponse {
  bool? status;
  PreviewBillData? data;
  String? message;

  PreviewBillResponse({this.status, this.data, this.message});

  PreviewBillResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? PreviewBillData.fromJson(json['data']) : null;
    message = json['message'];
  }
}

class PreviewBillData {
  int? customerId;
  String? customerName;
  int? counterId;
  int? isscheduled;
  String? counterName;
  List<PoojaDetails>? poojaDetails;

  PreviewBillData(
      {this.customerId,
      this.customerName,
      this.isscheduled,
      this.counterId,
      this.counterName,
      this.poojaDetails});

  PreviewBillData.fromJson(Map<String, dynamic> json) {
    customerId = TypeConverter.toInt(json['customer_id']);
    customerName = json['customer_name'];
    isscheduled = TypeConverter.toInt(json['is_scheduled']);
    counterId = TypeConverter.toInt(json['counter_id']);
    counterName = json['counter_name'];
    if (json['pooja_details'] != null) {
      poojaDetails = <PoojaDetails>[];
      json['pooja_details'].forEach((v) {
        poojaDetails!.add(PoojaDetails.fromJson(v));
      });
    }
  }
}
