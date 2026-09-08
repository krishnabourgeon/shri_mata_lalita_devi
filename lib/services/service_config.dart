import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:punnyam/models/activebooking_datamodel.dart';
import 'package:punnyam/models/coconut_datamodel.dart';
import 'package:punnyam/models/counterylist_model.dart';
import 'package:punnyam/models/dieties_response_model.dart';
import 'package:punnyam/models/error_response_model.dart';
import 'package:punnyam/models/forgot_password_model.dart';
import 'package:punnyam/models/getprofile_datamodel.dart';
import 'package:punnyam/models/login_response_model.dart';
import 'package:punnyam/models/otp_datamodel.dart';
import 'package:punnyam/models/payment_mode_response.dart';
import 'package:punnyam/models/pooja_response_model.dart';
import 'package:punnyam/models/postal_chargemodel.dart';
import 'package:punnyam/models/prevactivebooking_datamodel.dart';
import 'package:punnyam/models/preview_bill_response.dart';
import 'package:punnyam/models/quickbill_datamodel.dart';
import 'package:punnyam/models/reset_password_model.dart';
import 'package:punnyam/models/save_bill_body.dart';
import 'package:punnyam/models/save_bill_response.dart';
import 'package:punnyam/models/savequickbillresponse_datamodel.dart';
import 'package:punnyam/models/showaddresmodel.dart';
import 'package:punnyam/models/special_star_response.dart';
import 'package:punnyam/models/starts_response_model.dart';
import 'package:punnyam/models/subpooja_datamodel.dart';
import 'package:punnyam/models/verify_otp_model.dart';
import 'package:punnyam/models/version_datamodel.dart';
import 'package:punnyam/services/network/base_client.dart';
import 'package:async/async.dart';
import 'package:punnyam/services/network/helpers.dart';

class ServiceConfig {
  Future<Result> getversion() async {
    Result res = await BaseClient.get('api/version');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('version response $response');
      VersionDataModel versionResponse = VersionDataModel.fromJson(response);
      return (versionResponse.success)
          ? Result.value(versionResponse)
          : Result.error(versionResponse);
    }
  }

  Future<Result> login({String? mobile, String? password}) async {
    Map<String, dynamic> body = {
      'mobile': mobile ?? '',
      'password': password ?? ''
    };

    Result res = await BaseClient.post('api/PT10/auth/login', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, login failed');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('login response $response');
      LoginResponseModel loginResponseModel =
          LoginResponseModel.fromJson(response);
      return (loginResponseModel.status ?? false)
          ? Result.value(loginResponseModel)
          : Result.error(loginResponseModel);
    }
  }

  Future<Result> signup(
      {String? mobile, String? pass, String? conpass, String? name}) async {
    Map<String, dynamic> body = {
      "name": name,
      "mobile": mobile,
      "password": pass,
      "password_confirmation": conpass
    };

    Result res = await BaseClient.post('api/PT10/auth/signup', body: body);

    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, signup failed');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('sign response $response');
      LoginResponseModel loginResponseModel =
          LoginResponseModel.fromJson(response);
      return (loginResponseModel.status ?? false)
          ? Result.value(loginResponseModel)
          : Result.error(loginResponseModel);
    }
  }

  Future<Result> sendotp({String? mobile}) async {
    Map<String, dynamic> body = {'mobile': mobile ?? ''};

    Result res = await BaseClient.post('api/PT10/auth/send-otp', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Otp failed');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('login response $response');
      OtpDatamodel sendotp = OtpDatamodel.fromJson(response);
      return (sendotp.status ?? false)
          ? Result.value(sendotp)
          : Result.error(sendotp);
    }
  }


    Future<Result> forgotPasswprdsendotp({String? mobile}) async {
    Map<String, dynamic> body = {'mobile': mobile ?? ''};

    Result res = await BaseClient.post('api/PT10/auth/forgot-password/send-otp', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Otp failed');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('forgot password response $response');
      ForgotPasswordModel sendotp = ForgotPasswordModel.fromJson(response);
      return sendotp.status
          ? Result.value(sendotp)
          : Result.error(sendotp);
    }
  }


  Future<Result> verifyotp({String? mobile,int? otp}) async {
    Map<String, dynamic> body = {'mobile': mobile ?? '','otp': otp ?? 0};

    Result res = await BaseClient.post('api/PT10/auth/forgot-password/verify', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Otp failed');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('verify response $response');
      VerifyOtpModel verifyotp = VerifyOtpModel.fromJson(response);
      return verifyotp.status
          ? Result.value(verifyotp)
          : Result.error(verifyotp);
    }
  }


  Future<Result> resetPassword({String? mobile,int? otp,String? password,String? passwordconfirmation}) async {
    Map<String, dynamic> body = {'mobile': mobile ?? '',
    'otp': otp ?? 0,
    'password': password ?? '',
    'password_confirmation': passwordconfirmation ?? ''};

    Result res = await BaseClient.post('api/PT10/auth/forgot-password/reset', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Otp failed');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('reset password response $response');
      ResetPasswordModel resetPasswordModel = ResetPasswordModel.fromJson(response);
      return resetPasswordModel.status
          ? Result.value(resetPasswordModel)
          : Result.error(resetPasswordModel);
    }
  }

  Future<Result> getprofile() async {
    Result res = await BaseClient.post('api/PT10/profile');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('profile response $response');
      ProfileDatamodel profileResponse = ProfileDatamodel.fromJson(response);
      return (profileResponse.status ?? false)
          ? Result.value(profileResponse)
          : Result.error(profileResponse);
    }
  }

  Future<Result> updateprofile(
      {String? name,
      String? house,
      String? street,
      String? post,
      String? district,
      String? pincode,
      String? email,
      String? state}) async {
    Map<String, dynamic> body = {
      "name": name,
      "house": house,
      "street": street,
      "post": post,
      "district": district,
      "state": state,
      "pincode": pincode,
      "email": email
    };

    Result res = await BaseClient.put('api/PT10/profile', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('profile response $response');
      ProfileDatamodel profileResponse = ProfileDatamodel.fromJson(response);
      return (profileResponse.status ?? false)
          ? Result.value(profileResponse)
          : Result.error(profileResponse);
    }
  }

  Future<Result> getDeities() async {
    Result res = await BaseClient.get('api/PT10/deities');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('deities response $response');
      DeitiesResponse deitiesResponse = DeitiesResponse.fromJson(response);
      return (deitiesResponse.status ?? false)
          ? Result.value(deitiesResponse)
          : Result.error(deitiesResponse);
    }
  }

  Future<Result> getStarts() async {
    Result res = await BaseClient.get('api/PT10/stars');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('stars response $response');
      StarsResponse starsResponse = StarsResponse.fromJson(response);
      return (starsResponse.status ?? false)
          ? Result.value(starsResponse)
          : Result.error(starsResponse);
    }
  }

  Future<Result> getSpecialStars() async {
    Result res = await BaseClient.get('api/PT10/special-stars');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('special star response $response');
      SpecialStarResponse specialStarResponse =
          SpecialStarResponse.fromJson(response);
      return (specialStarResponse.status ?? false)
          ? Result.value(specialStarResponse)
          : Result.error(specialStarResponse);
    }
  }

  Future<Result> getPoojas(String deityId) async {
    Result res =
        await BaseClient.post('api/PT10/deity/poojas', body: {"deity": deityId});
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('pooja response $response');
      PoojaResponse poojaResponse = PoojaResponse.fromJson(response);

      return (poojaResponse.status ?? false)
          ? Result.value(poojaResponse)
          : Result.error(poojaResponse);
    }
  }

  Future<Result> getSubPoojas(String deityId, String poojaid) async {
    Result res = await BaseClient.post('deity/getSubPoojas',
        body: {"deity": deityId, "id": poojaid});
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('sub pooja response $response');
      SubpoojaResponse poojaResponse = SubpoojaResponse.fromJson(response);

      return (poojaResponse.status ?? false)
          ? Result.value(poojaResponse)
          : Result.error(poojaResponse);
    }
  }

  Future<Result> getcoconutRate() async {
    Result res = await BaseClient.post('deity/getCoconutRate');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');
      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('coconut response $response');
      CoconutResponse counterResponse = CoconutResponse.fromJson(response);
      return (counterResponse.status ?? false)
          ? Result.value(counterResponse)
          : Result.error(counterResponse);
    }
  }

  Future<Result> saveBill(SaveBillBody saveBillBody) async {
    Result res =
        await BaseClient.post('api/PT10/save-bill', body: saveBillBody.toJson());
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      if (kDebugMode) {
        print("save-bill get.....$response");
      }
      SaveBillResponse saveBillResponse = SaveBillResponse.fromJson(response);
      if (saveBillResponse.status == true) {
        Helpers.successToast(saveBillResponse.message.toString());
      }
      return (saveBillResponse.status ?? false)
          ? Result.value(saveBillResponse)
          : Result.error(saveBillResponse);
    }
  }

  Future<Result> getcounterylist() async {
    Result res = await BaseClient.post('api/PT10/Countries');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      debugPrint('counterylist response $response');
      Counterymodel counteryResponse = Counterymodel.fromJson(response);
      return (counteryResponse.status ?? false)
          ? Result.value(counteryResponse)
          : Result.error(counteryResponse);
    }
  }

  Future<Result> getPreviewBill(SaveBillBody previewBillBody) async {
    Result res = await BaseClient.post('api/PT10/preview-bill',
        body: previewBillBody.toJson());
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      PreviewBillResponse previewBillResponse =
          PreviewBillResponse.fromJson(response);

      debugPrint('preview bill response $response');
      return (previewBillResponse.status ?? false)
          ? Result.value(previewBillResponse)
          : Result.error(previewBillResponse);
    }
  }

  Future<Result> getPaymentModes() async {
    Result res = await BaseClient.get('api/PT10/payment-modes');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      PaymentModeResponse paymentModeResponse =
          PaymentModeResponse.fromJson(response);
      return (paymentModeResponse.status ?? false)
          ? Result.value(paymentModeResponse)
          : Result.error(paymentModeResponse);
    }
  }

  Future<Result> getactivebookings() async {
    Result res = await BaseClient.get('api/PT10/reports/pooja-summary-active');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      ActivebookingDatamodel activeModeResponse =
          ActivebookingDatamodel.fromJson(response);
      return (activeModeResponse.status ?? false)
          ? Result.value(activeModeResponse)
          : Result.error(activeModeResponse);
    }
  }

  Future<Result> getprevbookings() async {
    Result res = await BaseClient.get('api/PT10/reports/pooja-summary');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      PrevbookingDatamodel prevModeResponse =
          PrevbookingDatamodel.fromJson(response);
      return (prevModeResponse.status ?? false)
          ? Result.value(prevModeResponse)
          : Result.error(prevModeResponse);
    }
  }

  Future<Result> getquickbill() async {
    Result res = await BaseClient.get('api/PT10/quick-bill-pooja');
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      QuickbillDatamodel quickbillResponse =
          QuickbillDatamodel.fromJson(response);

      return (quickbillResponse.status ?? false)
          ? Result.value(quickbillResponse)
          : Result.error(quickbillResponse);
    }
  }

  Future<Result> savequickbill(
      {int? modeid, String? amt, List? poojalist}) async {
    final body = {
      "payment_mode": modeid,
      "bill_amount": amt,
      "paid_amount": amt,
      "pooja_details": poojalist
    };
    Result res = await BaseClient.post('api/PT10/quick-bill', body: body);
    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;
      SavequickbillDatamodel quickbillResponse =
          SavequickbillDatamodel.fromJson(response);
      return (quickbillResponse.status ?? false)
          ? Result.value(quickbillResponse)
          : Result.error(quickbillResponse);
    }
  }

  Future<Result> getPostalCharges() async {
    Result res = await BaseClient.post('api/PT10/postalCharges');

    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'Oops...! Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;

      // Use your model helper function
      Postalchargesmodel postalChargesResponse =
          postalchargesmodelFromJson(jsonEncode(response));

      return (postalChargesResponse.status)
          ? Result.value(postalChargesResponse)
          : Result.error(postalChargesResponse);
    }
  }

  Future<Result> getShowAddress() async {
    Result res = await BaseClient.post('api/PT10/showAddress');

    if (res.isError) {
      ErrorResponseModel errorResponseModel =
          ErrorResponseModel(errorMessage: 'Oops...! Something went wrong');

      return Result.error(errorResponseModel);
    } else {
      var response = res.asValue!.value;

      // Use your model helper function
      Showaddresmodel showAddressResponse =
          showaddresmodelFromJson(jsonEncode(response));

      return (showAddressResponse.status)
          ? Result.value(showAddressResponse)
          : Result.error(showAddressResponse);
    }
  }

  // Future<Result> getBillList(String date) async {
  //   Result res = await BaseClient.get(
  //     'bill-list?date=${date.toString()}',
  //   );
  //   if (res.isError) {
  //     ErrorResponseModel errorResponseModel =
  //         ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

  //     return Result.error(errorResponseModel);
  //   } else {
  //     var response = res.asValue!.value;
  //     BillListResponseModel billListResponseModel =
  //         BillListResponseModel.fromJson(response);
  //     return (billListResponseModel.status ?? false)
  //         ? Result.value(billListResponseModel)
  //         : Result.error(billListResponseModel);
  //   }
  // }

  // Future<Result> getPoojaSummary(String fromDate, String toDate) async {
  //   // print("pagein api....${page}");
  //   Result res = await BaseClient.get(
  //     'reports/pooja-summary?from_date=${fromDate.toString()}&to_date=${toDate.toString()}',
  //   );
  //   if (res.isError) {
  //     ErrorResponseModel errorResponseModel =
  //         ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

  //     return Result.error(errorResponseModel);
  //   } else {
  //     var response = res.asValue!.value;

  //     PoojaSummaryResponse poojaSummaryResponse =
  //         PoojaSummaryResponse.fromJson(response);
  //     // print("....responsepoojasummary...${response}");
  //     return (poojaSummaryResponse.status ?? false)
  //         ? Result.value(poojaSummaryResponse)
  //         : Result.error(poojaSummaryResponse);
  //   }
  // }

  // Future<Result> getCounterWiseSummary(String? fromDate) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   String? id = prefs.getString("counterid");
  //   Result res = await BaseClient.get('reports/counter-wise',
  //       map: {'from_date': fromDate ?? '', 'counter_id': id ?? '0'});
  //   if (res.isError) {
  //     ErrorResponseModel errorResponseModel =
  //         ErrorResponseModel(errorMessage: 'OOps...!, Something went wrong');

  //     return Result.error(errorResponseModel);
  //   } else {
  //     var response = res.asValue!.value;
  //     CounterWiseSummaryResponse counterWiseSummaryResponse =
  //         CounterWiseSummaryResponse.fromJson(response);
  //     return (counterWiseSummaryResponse.status ?? false)
  //         ? Result.value(counterWiseSummaryResponse)
  //         : Result.error(counterWiseSummaryResponse);
  //   }
  // }
}
