class LoginResponseModel {
  bool? status;
  String? message;
  String? token;
  int? customerid;
  String? customername;

  LoginResponseModel(
      {this.status,
      this.message,
      this.token,
      this.customerid,
      this.customername});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    token = json['token'];
    customerid = json['customer_id'];
    customername = json['customer_name'];
  }
}
