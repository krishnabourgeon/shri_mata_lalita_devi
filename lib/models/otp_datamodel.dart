class OtpDatamodel {
  bool? status;
  String? message;

  OtpDatamodel({this.status, this.message});

  OtpDatamodel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}
