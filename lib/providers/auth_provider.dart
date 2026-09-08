import 'package:flutter/cupertino.dart';
import 'package:punnyam/models/forgot_password_model.dart';
import 'package:punnyam/models/login_response_model.dart';
import 'package:punnyam/models/reset_password_model.dart';
import 'package:punnyam/models/verify_otp_model.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/provider_helper_class.dart';
import 'package:punnyam/services/shared_preference_helper.dart';

class AuthProvider extends ChangeNotifier with ProviderHelperClass {
  // TextEditingController loginPasswordController = TextEditingController();
  // TextEditingController nameController = TextEditingController();
  // TextEditingController emailController = TextEditingController();
  // TextEditingController punnyamCodeController = TextEditingController();
  // TextEditingController passwordController = TextEditingController();
  // TextEditingController confirmPasswordController = TextEditingController();
  bool vilisble = true;
  updatevisivle(val) {
    vilisble = val;
    notifyListeners();
  }

  bool vilisble1 = true;
  updatevisivle1(val) {
    vilisble1 = val;
    notifyListeners();
  }

  bool vilisble2 = true;
  updatevisivle2(val) {
    vilisble2 = val;
    notifyListeners();
  }

  String? errorToast;
  String? userNameValidationMessage;
  String? nameValidationMessage;
  String? emailValidationMessage;
  String? punnyamCodeValidationMessage;
  String? passwordValidationMessage;
  String? confirmPasswordValidationMessage;
  bool isLoginFormValidated = false;
  bool isRegisterFormValidated = false;
  bool isRememberCredentials = true;
  Future<void> login(
      {Function? onSuccess,
      Function? onFailure,
      String? mobile,
      String? password}) async {
    updateLoadState(LoaderState.loading);
    var res = await serviceConfig.login(mobile: mobile, password: password);
    if (res.isValue) {
      LoginResponseModel loginResponseModel = res.asValue!.value;

      await SharedPreferenceHelper.saveToken(loginResponseModel.token ?? '');
      await SharedPreferenceHelper.saveid(loginResponseModel.customerid);
                                      

      await SharedPreferenceHelper.savename(
          loginResponseModel.customername ?? '');
      Helpers.successToast("${loginResponseModel.message}");

      if (onSuccess != null) onSuccess();
      updateLoadState(LoaderState.loaded);
    } 
    else {
      errorToast = 'Login failed';
      if (onFailure != null) onFailure();
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> signup(
      {Function? onSuccess,
      Function? onFailure,
      String? mobile,
      String? pass,
      String? conpass,
      String? name}) async {
    updateLoadState(LoaderState.loading);
    var res = await serviceConfig.signup(
        mobile: mobile, name: name, pass: pass, conpass: conpass);
    if (res.isValue) {
      LoginResponseModel signupResponseModel = res.asValue!.value;
      Helpers.successToast("${signupResponseModel.message}");
      if (onSuccess != null) onSuccess();
      updateLoadState(LoaderState.loaded);
    } else {
      // errorToast = 'Signup failed';
      if (onFailure != null) onFailure();
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> sendotp(
      {Function? onSuccess, Function? onFailure, String? mobile}) async {
    updateLoadState(LoaderState.loading);
    // RegisterBody registerBody = RegisterBody(
    //     password: passwordController.text,
    //     email: emailController.text,
    //     confirmPassword: confirmPasswordController.text,
    //     name: nameController.text,
    //     punnyamCode: punnyamCodeController.text);
    var res = await serviceConfig.sendotp(mobile: mobile);
    if (res.isValue) {
      // OtpDatamodel sendotpResponseModel = res.asValue!.value;
      if (onSuccess != null) onSuccess();
      updateLoadState(LoaderState.loaded);
    } else {
      errorToast = 'Registration failed';
      if (onFailure != null) onFailure();
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> forgotPasswordSendOtp(
      {Function? onSuccess, Function? onFailure, String? mobile}) async {
    updateLoadState(LoaderState.loading);
    var res = await serviceConfig.forgotPasswprdsendotp(mobile: mobile);
    if (res.isValue) {
      ForgotPasswordModel forgotPasswordResponseModel = res.asValue!.value;
      Helpers.successToast(forgotPasswordResponseModel.message);
      if (onSuccess != null) onSuccess();
      updateLoadState(LoaderState.loaded);
    } else {
      errorToast = 'Failed to send OTP';
      if (onFailure != null) onFailure();
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> verifyOtp(
      {Function? onSuccess,
      Function? onFailure,
      String? mobile,
      int? otp}) async {
    updateLoadState(LoaderState.loading);
    var res = await serviceConfig.verifyotp(mobile: mobile, otp: otp);
    if (res.isValue) {
      VerifyOtpModel verifyOtpResponseModel = res.asValue!.value;
      Helpers.successToast(verifyOtpResponseModel.message);
      if (onSuccess != null) onSuccess();
      updateLoadState(LoaderState.loaded);
    } else {
      errorToast = 'Invalid or expired OTP';
      if (onFailure != null) onFailure();
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> resetPassword(
      {Function? onSuccess,
      Function? onFailure,
      String? mobile,
      int? otp,
      String? password,
      String? passwordconfirmation}) async {
    updateLoadState(LoaderState.loading);
    var res = await serviceConfig.resetPassword(
        mobile: mobile,
        otp: otp,
        password: password,
        passwordconfirmation: passwordconfirmation);
    if (res.isValue) {
      ResetPasswordModel resetPasswordResponseModel = res.asValue!.value;
      Helpers.successToast(resetPasswordResponseModel.message);
      if (onSuccess != null) onSuccess();
      updateLoadState(LoaderState.loaded);
    } else {
      errorToast = 'Failed to reset password';
      if (onFailure != null) onFailure();
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  // updateValidationMessages(
  //     {required ValidationTypes validationType,
  //     required String validationMessage}) {
  //   switch (validationType) {
  //     case ValidationTypes.name:
  //       if (validationMessage.isNotEmpty) {
  //         nameValidationMessage = validationMessage;
  //       } else {
  //         nameValidationMessage = null;
  //       }
  //       break;
  //     case ValidationTypes.email:
  //       if (validationMessage.isNotEmpty) {
  //         emailValidationMessage = validationMessage;
  //       } else {
  //         emailValidationMessage = null;
  //       }
  //       break;
  //     case ValidationTypes.punnyamCode:
  //       if (validationMessage.isNotEmpty) {
  //         punnyamCodeValidationMessage = validationMessage;
  //       } else {
  //         punnyamCodeValidationMessage = null;
  //       }
  //       break;
  //     case ValidationTypes.password:
  //       if (validationMessage.isNotEmpty) {
  //         passwordValidationMessage = validationMessage;
  //       } else {
  //         passwordValidationMessage = null;
  //       }
  //       break;
  //     case ValidationTypes.confirmPassword:
  //       if (validationMessage.isNotEmpty) {
  //         confirmPasswordValidationMessage = validationMessage;
  //       } else {
  //         confirmPasswordValidationMessage = null;
  //       }
  //       break;
  //     case ValidationTypes.userName:
  //       if (validationMessage.isNotEmpty) {
  //         userNameValidationMessage = validationMessage;
  //       } else {
  //         userNameValidationMessage = null;
  //       }
  //       break;
  //   }
  //   updateLoginFormState();
  //   updateRegisterFormState();
  //   notifyListeners();
  // }

  // updateLoginFormState() {
  //   if (loginUsernameController.text.isNotEmpty &&
  //       loginPasswordController.text.isNotEmpty &&
  //       userNameValidationMessage == null) {
  //     isLoginFormValidated = true;
  //   } else {
  //     isLoginFormValidated = false;
  //   }
  //   debugPrint('is login form validated $isLoginFormValidated');
  //   notifyListeners();
  // }

  // updateRegisterFormState() {
  //   if (nameController.text.isNotEmpty &&
  //       emailController.text.isNotEmpty &&
  //       punnyamCodeController.text.isNotEmpty &&
  //       passwordController.text.isNotEmpty &&
  //       confirmPasswordController.text.isNotEmpty &&
  //       nameValidationMessage == null &&
  //       emailValidationMessage == null &&
  //       punnyamCodeValidationMessage == null &&
  //       passwordValidationMessage == null &&
  //       confirmPasswordValidationMessage == null) {
  //     isRegisterFormValidated = true;
  //   } else {
  //     isRegisterFormValidated = false;
  //   }
  //   notifyListeners();
  // }

  updateRememberMeValue(bool value) {
    isRememberCredentials = value;
    notifyListeners();
  }

  // clearValues() {
  //   nameController.clear();
  //   emailController.clear();
  //   punnyamCodeController.clear();
  //   passwordController.clear();
  //   confirmPasswordController.clear();
  //   loginUsernameController.clear();
  //   loginPasswordController.clear();
  //   nameValidationMessage = null;
  //   emailValidationMessage = null;
  //   punnyamCodeValidationMessage = null;
  //   passwordValidationMessage = null;
  //   confirmPasswordValidationMessage = null;
  //   userNameValidationMessage = null;
  //   notifyListeners();
  // }

  @override
  void updateLoadState(LoaderState state) {
    loaderState = state;
    notifyListeners();
  }
}
