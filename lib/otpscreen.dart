import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/common/common_button.dart';
import 'package:punnyam/common/count_down.dart';
import 'package:punnyam/providers/auth_provider.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/screens/home/home.dart';
import 'package:punnyam/services/network/helpers.dart';

class Otpscreen extends StatefulWidget {
  const Otpscreen({super.key, this.phn});
  final String? phn;

  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);

  final ValueNotifier<int> _currentMicroSeconds =
      ValueNotifier<int>(60 * 1000000);
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = Color.fromRGBO(171, 134, 23, 1);
    const fillColor = Color.fromARGB(255, 172, 144, 84);
    const borderColor = Color.fromRGBO(23, 171, 144, 0.4);

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 22, color: Colors.white),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: borderColor),
      ),
    );

    return Scaffold(
      body: Consumer<AuthProvider>(builder: (context, authProvider, child) {
        return SingleChildScrollView(
          child: Column(
            children: [
              50.verticalSpace,
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey)),
                      child: const Icon(
                        Icons.chevron_left,
                        color: Colors.grey,
                      ),
                    ),
                    // child: Container(
                    //     width: 38.w,
                    //     height: 38.h,
                    //     decoration: BoxDecoration(
                    //         shape: BoxShape.circle,
                    //         border: Border.all(
                    //             color: const Color.fromRGBO(218, 218, 218, 1))),
                    //     child: const Icon(Icons.chevron_left)),
                  ),
                ],
              ),
              30.verticalSpace,
              Row(
                children: [
                  Text(
                    "Enter the OTP",
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 25.sp,
                        color: const Color.fromRGBO(0, 0, 0, 1)),
                  ),
                ],
              ),
              Row(
                children: [
                  20.verticalSpace,
                  Text(
                    "We’ve send a code to ${widget.phn}",
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        color: const Color.fromRGBO(0, 0, 0, 1)),
                  ),
                ],
              ),
              70.verticalSpace,
              Directionality(
                // Specify direction if desired
                textDirection: TextDirection.ltr,
                child: Pinput(
                  length: 6,
                  autofocus: true,
                  controller: pinController,
                  focusNode: focusNode,
                  // SMS autofill (previously via smart_auth, pulled in by
                  // pinput <6.0.0) is gone: pinput 6.x made it opt-in via a
                  // custom SmsRetriever implementation instead of bundling
                  // one, since smart_auth's own Android dependency
                  // (play-services-auth 20.7.0) no longer contains the
                  // Smart Lock Credentials API its code referenced, which
                  // broke release (R8) builds. Not wired back up — OTP
                  // entry still works, just typed/pasted manually.
                  defaultPinTheme: defaultPinTheme,
                  separatorBuilder: (index) => const SizedBox(width: 8),
                  // validator: (value) {
                  //   return value == '2222' ? null : 'Pin is incorrect';
                  // },
                  // onClipboardFound: (value) {
                  //   debugPrint('onClipboardFound: $value');
                  //   pinController.setText(value);
                  // },
                  hapticFeedbackType: HapticFeedbackType.lightImpact,
                  onCompleted: (pin) {
                    debugPrint('onCompleted: $pin');
                  },
                  onChanged: (value) {
                    debugPrint('onChanged: $value');
                  },
                  cursor: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 9),
                        width: 22,
                        height: 1,
                        color: focusedBorderColor,
                      ),
                    ],
                  ),
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: focusedBorderColor),
                    ),
                  ),
                  submittedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(19),
                      border: Border.all(color: focusedBorderColor),
                    ),
                  ),
                  errorPinTheme: defaultPinTheme.copyBorderWith(
                    border: Border.all(color: Colors.redAccent),
                  ),
                ),
              ),

              20.verticalSpace,
              CountDown(seconds: 60, currentMicroSeconds: _currentMicroSeconds),

              340.verticalSpace,
              // InkWell(
              //   onTap: () => Navigator.of(context).pushAndRemoveUntil(
              //       MaterialPageRoute(builder: (context) => const Navbarscreen()),
              //       (Route<dynamic> route) => false),
              //   child: Container(
              //     decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(10.r),
              //         color: const Color.fromRGBO(23, 122, 99, 1)),
              //     width: 348.w,
              //     height: 49.h,
              //     child: Center(
              //       child: Text(
              //         "Confirm",
              //         style: TextStyle(
              //             fontWeight: FontWeight.w500,
              //             fontSize: 15.sp,
              //             color: const Color.fromRGBO(255, 255, 255, 1)),
              //       ),
              //     ),
              //   ),
              // ),
              ValueListenableBuilder<bool>(
                valueListenable: isLoading,
                builder: (context, value, child) => CommonButton(
                    title: 'Confirm',
                    colors: const Color.fromRGBO(255, 229, 0, 1),
                    isLoading: isLoading.value,
                    onPressed: () {
                      final home = context.read<HomeProvider>();
                      final bill = context.read<BillingProvider>();

                      isLoading.value = true;
                      if (isLoading.value) {
                        FocusScope.of(context).unfocus();
                        authProvider.login(
                            mobile: widget.phn,
                            password: pinController.text,
                            onSuccess: () async {
                              await home.getprofile();
                              // await home.getquickbill();
                              if (!context.mounted) return;
                              await bill.getactivebookings(context);
                              if (!context.mounted) return;
                              await bill.getprevbookings(context);
                              bill.getStars();
                              if (!context.mounted) return;
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Home(),
                                  )).then((value) {
                                // ignore: use_build_context_synchronously
                                bill.getPaymentModes(context);
                                isLoading.value = false;
                                pinController.clear();
                              });
                            },
                            onFailure: () {
                              isLoading.value = false;
                              Helpers.successToast(
                                  authProvider.errorToast ?? '');
                            });
                      } else {}
                    }),
              )
            ],
          ).horizontalPadding(20.w),
        );
      }),
    );
  }
}
