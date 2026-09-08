import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/providers/auth_provider.dart';
import 'package:punnyam/samlogin.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/validation_helper.dart';

/// Final step of "forgot password": set a new password via POST
/// api/PT10/auth/forgot-password/reset (mobile + otp + password +
/// password_confirmation). There's no auto-login token in the response,
/// so on success this sends the user back to Login to sign in with the
/// new password.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.mobile, this.otp});
  final String mobile;
  final int? otp;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final ValueNotifier<bool> isloading = ValueNotifier<bool>(false);
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  String? _passwordError;
  String? _confirmError;

  // Same palette as the rest of the redesigned auth flow.
  static const Color maroon = Color.fromARGB(255, 80, 2, 2);
  static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
  static const Color maroonSoft = Color.fromARGB(255, 133, 49, 49);
  static const Color gold = Color.fromARGB(255, 245, 205, 118);
  static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
  static const Color goldDark = Color.fromARGB(255, 87, 61, 5);

  @override
  void dispose() {
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({
    required String label,
    required bool obscured,
    required VoidCallback toggleObscured,
    String? errorText,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.92),
      hintText: label,
      errorText: errorText,
      hintStyle: TextStyle(fontSize: 13.sp, color: maroonSoft),
      prefixIcon: Icon(Icons.lock_outline, color: maroon, size: 20.sp),
      suffixIcon: IconButton(
        onPressed: toggleObscured,
        icon: Icon(
          obscured ? Icons.visibility_off : Icons.visibility,
          color: maroonSoft,
          size: 20.sp,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 16.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.4)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: const BorderSide(color: goldDeep, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide.none,
      ),
    );
  }

  bool _validate() {
    setState(() {
      _passwordError = ValidationHelperClass.validatePassword(password.text);
      _confirmError = confirmPassword.text.trim().isEmpty
          ? 'Confirm your password'
          : confirmPassword.text.trim() != password.text.trim()
              ? 'Passwords do not match'
              : null;
    });
    return _passwordError == null && _confirmError == null;
  }

  void _submit() {
    if (!_validate()) return;
    FocusScope.of(context).unfocus();
    final authProvider = context.read<AuthProvider>();
    isloading.value = true;
    authProvider.resetPassword(
      mobile: widget.mobile,
      otp: widget.otp,
      password: password.text.trim(),
      passwordconfirmation: confirmPassword.text.trim(),
      onSuccess: () {
        isloading.value = false;
        if (!mounted) return;
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const Samloginscreen()),
          (route) => false,
        );
      },
      onFailure: () {
        isloading.value = false;
        Helpers.successToast(authProvider.errorToast ?? 'Failed to reset password');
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
                child:
                    Icon(Icons.password_rounded, color: gold, size: 46.sp),
              ),
              16.verticalSpace,
              Text(
                "Set New Password",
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
                  "Choose a new password for your account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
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
                          TextField(
                            controller: password,
                            obscureText: _obscurePassword,
                            style: const TextStyle(color: maroonDeep),
                            onChanged: (_) {
                              if (_passwordError != null) {
                                setState(() => _passwordError = null);
                              }
                            },
                            decoration: _fieldDecoration(
                              label: 'New Password',
                              obscured: _obscurePassword,
                              toggleObscured: () => setState(
                                  () => _obscurePassword = !_obscurePassword),
                              errorText: _passwordError,
                            ),
                          ),
                          14.verticalSpace,
                          TextField(
                            controller: confirmPassword,
                            obscureText: _obscureConfirm,
                            style: const TextStyle(color: maroonDeep),
                            onChanged: (_) {
                              if (_confirmError != null) {
                                setState(() => _confirmError = null);
                              }
                            },
                            decoration: _fieldDecoration(
                              label: 'Confirm Password',
                              obscured: _obscureConfirm,
                              toggleObscured: () => setState(
                                  () => _obscureConfirm = !_obscureConfirm),
                              errorText: _confirmError,
                            ),
                          ),
                          28.verticalSpace,
                          ValueListenableBuilder<bool>(
                            valueListenable: isloading,
                            builder: (context, value, child) => InkWell(
                              borderRadius: BorderRadius.circular(30.r),
                              onTap: value ? null : _submit,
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
                                        'Reset Password',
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
