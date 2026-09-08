import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/count_down.dart';
import 'package:punnyam/providers/auth_provider.dart';
import 'package:punnyam/reset_password_screen.dart';
import 'package:punnyam/services/network/helpers.dart';

/// Second step of "forgot password": verify the OTP sent by
/// ForgotPasswordScreen against POST api/PT10/auth/forgot-password/verify.
/// On success it hands off to ResetPasswordScreen (mobile + otp) to
/// actually set the new password via POST
/// api/PT10/auth/forgot-password/reset.
class VerifyForgotPasswordOtpScreen extends StatefulWidget {
  const VerifyForgotPasswordOtpScreen({super.key, required this.mobile});
  final String mobile;

  @override
  State<VerifyForgotPasswordOtpScreen> createState() =>
      _VerifyForgotPasswordOtpScreenState();
}

class _VerifyForgotPasswordOtpScreenState
    extends State<VerifyForgotPasswordOtpScreen> {
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<int> _currentMicroSeconds =
      ValueNotifier<int>(60 * 1000000);
  final pinController = TextEditingController();
  final focusNode = FocusNode();

  // Same palette as the redesigned login / forgot-password screens.
  static const Color maroon = Color.fromARGB(255, 80, 2, 2);
  static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
  static const Color gold = Color.fromARGB(255, 245, 205, 118);
  static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
  static const Color goldDark = Color.fromARGB(255, 87, 61, 5);
  static const Color cream = Color.fromARGB(255, 252, 241, 228);

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  void _verify() {
    if (pinController.text.length != 6) {
      Helpers.successToast("Please enter the 6-digit code");
      return;
    }
    FocusScope.of(context).unfocus();
    final authProvider = context.read<AuthProvider>();
    isLoading.value = true;
    final otp = int.tryParse(pinController.text);
    authProvider.verifyOtp(
      mobile: widget.mobile,
      otp: otp,
      onSuccess: () {
        isLoading.value = false;
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => ResetPasswordScreen(
              mobile: widget.mobile,
              otp: otp,
            ),
          ),
        );
      },
      onFailure: () {
        isLoading.value = false;
        Helpers.successToast(authProvider.errorToast ?? 'Invalid OTP');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = gold;
    const fillColor = goldDeep;
    const borderColor = Color.fromRGBO(255, 255, 255, 0.35);

    final defaultPinTheme = PinTheme(
      width: 46.w,
      height: 52.h,
      textStyle: const TextStyle(fontSize: 20, color: Colors.white),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: borderColor),
        color: Colors.white.withValues(alpha: 0.06),
      ),
    );

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [maroon, maroonDeep],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              12.verticalSpace,
              Row(
                children: [
                  16.horizontalSpace,
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(20.r),
                    child: Container(
                      width: 38.w,
                      height: 38.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.18),
                        ),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
              10.verticalSpace,
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),
                child: Icon(Icons.mark_email_read_rounded,
                    color: gold, size: 46.sp),
              ),
              16.verticalSpace,
              Text(
                "Verify Code",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              8.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 36.w),
                child: Text(
                  "Enter the 6-digit code sent to ${widget.mobile}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: cream.withValues(alpha: 0.8),
                    fontSize: 13.sp,
                    height: 1.5,
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 28.h, 20.w, 24.h),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(20.w, 32.h, 20.w, 28.h),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(28.r),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Pinput(
                              length: 6,
                              autofocus: true,
                              controller: pinController,
                              focusNode: focusNode,
                              defaultPinTheme: defaultPinTheme,
                              separatorBuilder: (index) =>
                                  SizedBox(width: 6.w),
                              hapticFeedbackType: HapticFeedbackType.lightImpact,
                              focusedPinTheme: defaultPinTheme.copyWith(
                                decoration:
                                    defaultPinTheme.decoration!.copyWith(
                                  border: Border.all(
                                      color: focusedBorderColor, width: 2),
                                ),
                              ),
                              submittedPinTheme: defaultPinTheme.copyWith(
                                decoration:
                                    defaultPinTheme.decoration!.copyWith(
                                  color: fillColor.withValues(alpha: 0.4),
                                  border: Border.all(color: focusedBorderColor),
                                ),
                              ),
                              errorPinTheme: defaultPinTheme.copyBorderWith(
                                border: Border.all(color: Colors.redAccent),
                              ),
                            ),
                          ),
                          16.verticalSpace,
                          DefaultTextStyle(
                            style: TextStyle(
                                color: cream.withValues(alpha: 0.85),
                                fontSize: 13.sp),
                            child: CountDown(
                              seconds: 60,
                              currentMicroSeconds: _currentMicroSeconds,
                              onTap: () {
                                context
                                    .read<AuthProvider>()
                                    .forgotPasswordSendOtp(mobile: widget.mobile);
                              },
                            ),
                          ),
                          24.verticalSpace,
                          ValueListenableBuilder<bool>(
                            valueListenable: isLoading,
                            builder: (context, value, child) => InkWell(
                              borderRadius: BorderRadius.circular(30.r),
                              onTap: value ? null : _verify,
                              child: Container(
                                width: double.infinity,
                                height: 52.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [
                                    goldDark,
                                    goldDeep,
                                    goldDark,
                                  ]),
                                  borderRadius: BorderRadius.circular(30.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.25),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: value
                                    ? SizedBox(
                                        height: 22.h,
                                        width: 22.h,
                                        child: const CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : Text(
                                        'Verify',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.0,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
