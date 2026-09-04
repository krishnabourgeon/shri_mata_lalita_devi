import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/otpscreen.dart';
import 'package:punnyam/providers/auth_provider.dart';
import 'package:punnyam/services/network/helpers.dart';

/// Lets a user who forgot their password sign back in via a one-time
/// code instead — the backend has no separate "set a new password"
/// endpoint, only send-otp + OTP-as-password login (the same flow
/// [Otpscreen] already uses), so this screen reuses that.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final ValueNotifier<bool> isloading = ValueNotifier<bool>(false);
  final TextEditingController mobile = TextEditingController();

  // Same palette as the redesigned login screen.
  static const Color maroon = Color.fromARGB(255, 80, 2, 2);
  static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
  static const Color maroonSoft = Color.fromARGB(255, 133, 49, 49);
  static const Color gold = Color.fromARGB(255, 245, 205, 118);
  static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
  static const Color goldDark = Color.fromARGB(255, 87, 61, 5);
  static const Color cream = Color.fromARGB(255, 252, 241, 228);

  @override
  void dispose() {
    mobile.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.92),
      labelText: label,
      labelStyle: TextStyle(
        fontSize: 13.sp,
        color: maroonSoft,
      ),
      prefixIcon: Icon(icon, color: maroon, size: 20.sp),
      contentPadding: EdgeInsets.symmetric(vertical: 16.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.4)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: const BorderSide(color: goldDeep, width: 2.0),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide.none,
      ),
    );
  }

  void _sendCode() {
    if (mobile.text.length != 10) {
      Helpers.successToast("Please enter a valid mobile number");
      return;
    }
    FocusScope.of(context).unfocus();
    final authProvider = context.read<AuthProvider>();
    isloading.value = true;
    authProvider.sendotp(
      mobile: mobile.text,
      onSuccess: () {
        isloading.value = false;
        if (!mounted) return;
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => Otpscreen(phn: mobile.text),
          ),
        );
      },
      onFailure: () {
        isloading.value = false;
        Helpers.successToast(authProvider.errorToast ?? 'Failed to send code');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
              // Fixed header — back button, badge, and copy never scroll
              // or move, even when the field below is focused.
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
                child: Icon(Icons.lock_reset_rounded, color: gold, size: 46.sp),
              ),
              16.verticalSpace,
              Text(
                "Forgot Password?",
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
                  "Enter your registered mobile number — we'll send a one-time code so you can sign back in.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: cream.withValues(alpha: 0.8),
                    fontSize: 13.sp,
                    height: 1.5,
                  ),
                ),
              ),

              // Scrollable form card — only this part moves for the keyboard.
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 28.h, 20.w, 24.h),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 28.h),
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
                          Text(
                            'RESET WITH OTP',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 2.0,
                            ),
                          ),
                          6.verticalSpace,
                          Container(
                            width: 40.w,
                            height: 3.h,
                            decoration: BoxDecoration(
                              color: gold,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          ),
                          24.verticalSpace,
                          TextField(
                            controller: mobile,
                            keyboardType: TextInputType.number,
                            maxLength: 10,
                            style: const TextStyle(color: maroonDeep),
                            decoration: _fieldDecoration(
                              label: 'Phone Number',
                              icon: Icons.phone,
                            ).copyWith(counterText: ''),
                          ),
                          28.verticalSpace,
                          ValueListenableBuilder<bool>(
                            valueListenable: isloading,
                            builder: (context, value, child) => InkWell(
                              borderRadius: BorderRadius.circular(30.r),
                              onTap: value ? null : _sendCode,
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
                                        'Send OTP',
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
                          22.verticalSpace,
                          InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            child: Text(
                              "Back to Login",
                              style: TextStyle(
                                fontFamily: "SF Pro Display",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: gold,
                                decoration: TextDecoration.underline,
                                decorationColor: gold,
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
