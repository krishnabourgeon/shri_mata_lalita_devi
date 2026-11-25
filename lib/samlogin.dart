// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import 'package:punnyam/common/Helper/extension.dart';
// import 'package:punnyam/providers/auth_provider.dart';
// import 'package:punnyam/providers/billing_provider.dart';
// import 'package:punnyam/providers/home_provider.dart';
// import 'package:punnyam/samsignup.dart';
// import 'package:punnyam/screens/home/home.dart';

// import 'package:punnyam/services/network/helpers.dart';
// import 'package:shimmer/shimmer.dart';

// class Samloginscreen extends StatefulWidget {
//   const Samloginscreen({super.key});

//   @override
//   State<Samloginscreen> createState() => _SamloginscreenState();
// }

// class _SamloginscreenState extends State<Samloginscreen> {
//   final ValueNotifier<bool> isloading = ValueNotifier<bool>(false);

//   TextEditingController mobile = TextEditingController();
//   TextEditingController password = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       appBar: AppBar(
//           toolbarHeight: 0,
//           elevation: 0,
//           systemOverlayStyle: const SystemUiOverlayStyle(
//             statusBarColor: Colors.white,
//             statusBarIconBrightness: Brightness.dark,
//             statusBarBrightness: Brightness.light,
//           )),
//       body: Consumer<AuthProvider>(builder: (context, authProvider, child) {
//         return Container(
//           decoration: const BoxDecoration(
//               gradient: LinearGradient(colors: [
//             Colors.white,
//             Colors.white,
//             Color.fromARGB(255, 151, 44, 44),
//           ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
//           child: Column(
//             children: [
//               // Fixed header — logo + welcome text never scroll or move,
//               // even when a field below is focused and the keyboard opens.
//               30.verticalSpace,
//               Image.asset(
//                 'assets/lalita-devi-logo.png', // Replace with your app's logo
//                 height: 150,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "Welcome to",
//                     style: TextStyle(
//                         color: const Color.fromARGB(255, 181, 122, 44),
//                         fontSize: 20.sp),
//                   ),
//                 ],
//               ),
//               Shimmer.fromColors(
//                 baseColor:
//                     const Color.fromARGB(255, 133, 49, 49), // White color
//                 highlightColor:
//                     const Color.fromARGB(255, 245, 205, 118), // Golden color
//                 period:
//                     const Duration(seconds: 3), // Duration of shimmer animation
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "MAA LALITA DEVI MANDIR",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22.sp,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),
//               Shimmer.fromColors(
//                 baseColor:
//                     const Color.fromARGB(255, 133, 49, 49), // White color
//                 highlightColor:
//                     const Color.fromARGB(255, 245, 205, 118), // Golden color
//                 period:
//                     const Duration(seconds: 3), // Duration of shimmer animation
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "TEMPLE NAIMISHARANYA",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22.sp,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),
//               // Scrollable form — only this part moves for the keyboard.
//               Expanded(
//                 child: Center(
//                   child: SingleChildScrollView(
//                     padding: EdgeInsets.only(
//                         bottom: MediaQuery.of(context).viewInsets.bottom),
//                     child: Container(
//                       //width: MediaQuery.of(context).size.width * 0.85,
//                       padding: const EdgeInsets.all(40),
//                       decoration: BoxDecoration(
//                         // color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         // boxShadow: [
//                         //   BoxShadow(
//                         //     color: Colors.black26,
//                         //     blurRadius: 10,
//                         //     offset: Offset(0, 5),
//                         //   ),
//                         // ],
//                       ),
//                       child: Column(
//                         //         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Text(
//                             'LOGIN',
//                             style: TextStyle(
//                                 fontSize: 20,
//                                 // fontWeight: FontWeight.bold,
//                                 color: Color(0xFF001F54)),
//                           ),
//                           20.verticalSpace,
//                           TextField(
//                             controller: mobile,
//                             keyboardType: TextInputType.number,
//                             decoration: InputDecoration(
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                                 borderSide: const BorderSide(
//                                   color: Color.fromARGB(255, 181, 122,
//                                       44), // Change the border color to orange
//                                   width: 2.0,
//                                 ),
//                               ),
//                               labelText: 'Phone Number',
//                               labelStyle: TextStyle(
//                                 fontSize: 13.sp,
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                               prefixIcon: const Icon(Icons.phone,
//                                   color: Color(0xFF001F54)),
//                             ),
//                           ),
//                           10.verticalSpace,
//                           TextField(
//                             controller: password,
//                             keyboardType: TextInputType.text,
//                             decoration: InputDecoration(
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                   borderSide: const BorderSide(
//                                     color: Color.fromARGB(255, 181, 122,
//                                         44), // Change the border color to orange
//                                     width: 2.0,
//                                   ),
//                                 ),
//                                 labelText: 'Password',
//                                 labelStyle: TextStyle(
//                                   fontSize: 13.sp,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                                 prefixIcon: const Icon(Icons.lock,
//                                     color: Color(0xFF001F54)),
//                                 suffixIcon: IconButton(
//                                     onPressed: () {
//                                       authProvider.updatevisivle(
//                                           authProvider.vilisble == false
//                                               ? true
//                                               : false);
//                                     },
//                                     icon: Icon(
//                                       authProvider.vilisble == true
//                                           ? Icons.visibility_off
//                                           : Icons.visibility,
//                                       color: Colors.black,
//                                     ))),
//                             obscureText: authProvider.vilisble,
//                           ),
//                           20.verticalSpace,
//                           ValueListenableBuilder<bool>(
//                             valueListenable: isloading,
//                             builder: (context, value, child) => InkWell(
//                               onTap: () {
//                                 if (mobile.text.length == 10) {
//                                   final home = context.read<HomeProvider>();
//                                   final bill = context.read<BillingProvider>();

//                                   isloading.value = true;
//                                   if (isloading.value) {
//                                     FocusScope.of(context).unfocus();
//                                     authProvider.login(
//                                         mobile: mobile.text,
//                                         password: password.text,
//                                         onSuccess: () async {
//                                           await home.getprofile();
//                                           // await home.getquickbill();
//                                           if (!context.mounted) return;
//                                           await bill.getactivebookings(context);
//                                           if (!context.mounted) return;
//                                           await bill.getprevbookings(context);
//                                           bill.getStars();
//                                           if (!context.mounted) return;
//                                           Navigator.pushReplacement(
//                                               context,
//                                               MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     const Home(),
//                                               )).then((value) {
//                                             // ignore: use_build_context_synchronously
//                                             bill.getPaymentModes(context);
//                                             isloading.value = false;
//                                             mobile.clear();
//                                             password.clear();
//                                           });
//                                         },
//                                         onFailure: () {
//                                           isloading.value = false;
//                                           // Helpers.successToast(
//                                           //     authProvider.errorToast ?? '');
//                                         });
//                                   } else {}
//                                 } else {
//                                   Helpers.successToast(
//                                       "Please enter a valid mobile number");
//                                 }
//                               },
//                               child: Container(
//                                 width: double.infinity, // Full width

//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(colors: [
//                                     Color.fromARGB(255, 87, 61, 5),
//                                     Color.fromARGB(255, 172, 144, 84),
//                                     Color.fromARGB(255, 87, 61, 5)
//                                     // Color.fromARGB(255, 87, 61, 5),
//                                     // Color.fromARGB(255, 87, 61, 5),
//                                   ]),
//                                   // color: const Color.fromARGB(
//                                   //     255, 181, 122, 44), // Button color
//                                   borderRadius: BorderRadius.circular(
//                                       30), // Rounded corners
//                                 ),
//                                 child: Center(
//                                   child: isloading.value == true
//                                       ? const CircularProgressIndicator(
//                                           color: Colors.white,
//                                         )
//                                       : const Text(
//                                           'Login',
//                                           style: TextStyle(
//                                             fontSize: 18,
//                                             color: Colors.white, // Text color
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                 ).verticalPadding(15.h),
//                               ),
//                             ),
//                           ),
//                           20.verticalSpace,
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "If you don’t have an account ?",
//                                 style: TextStyle(
//                                     fontFamily: "SF Pro Display",
//                                     fontSize: 13.sp,
//                                     fontWeight: FontWeight.w500,
//                                     color: Colors.white),
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   Navigator.of(context).push(MaterialPageRoute(
//                                     builder: (context) => const Samsignup(),
//                                   ));
//                                 },
//                                 child: Text(
//                                   "SignUp",
//                                   style: TextStyle(
//                                       fontFamily: "SF Pro Display",
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w500,
//                                       color: const Color(0xFF001F54)),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/providers/auth_provider.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/forgotpassword.dart';
import 'package:punnyam/samsignup.dart';
import 'package:punnyam/screens/home/home.dart';

import 'package:punnyam/services/network/helpers.dart';
import 'package:shimmer/shimmer.dart';

class Samloginscreen extends StatefulWidget {
  const Samloginscreen({super.key});

  @override
  State<Samloginscreen> createState() => _SamloginscreenState();
}

class _SamloginscreenState extends State<Samloginscreen> {
  final ValueNotifier<bool> isloading = ValueNotifier<bool>(false);

  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();

  static const Color maroon = Color.fromARGB(255, 80, 2, 2);
  static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
  static const Color maroonSoft = Color.fromARGB(255, 133, 49, 49);
  static const Color gold = Color.fromARGB(255, 245, 205, 118);
  static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
  static const Color goldDark = Color.fromARGB(255, 87, 61, 5);
  static const Color cream = Color.fromARGB(255, 252, 241, 228);

  InputDecoration _fieldDecoration({
    required String label,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withOpacity(0.92),
      hintText: label,
      hintStyle: TextStyle(
        fontSize: 13.sp,
        color: maroonSoft,
      ),
      prefixIcon: Icon(icon, color: maroon, size: 20.sp),
      suffixIcon: suffix,
      contentPadding: EdgeInsets.symmetric(vertical: 16.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.4)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide(color: goldDeep, width: 2.0),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide.none,
      ),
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
      body: Consumer<AuthProvider>(builder: (context, authProvider, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                maroon,
                maroonDeep,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Fixed header — logo + welcome text never scroll or move,
                // even when a field below is focused and the keyboard opens.
                18.verticalSpace,
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.06),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                    ),
                  ),
                  child: Image.asset(
                    'assets/lalita-devi-logo.png',
                    height: 90.h,
                  ),
                ),
                14.verticalSpace,
                Text(
                  "Welcome back to",
                  style: TextStyle(
                    color: cream.withOpacity(0.85),
                    fontSize: 14.sp,
                    letterSpacing: 1.0,
                  ),
                ),
                4.verticalSpace,
                Shimmer.fromColors(
                  baseColor: Colors.white,
                  highlightColor: gold,
                  period: const Duration(seconds: 3),
                  child: Text(
                    "MAA LALITA DEVI MANDIR",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                // Shimmer.fromColors(
                //   baseColor: Colors.white,
                //   highlightColor: gold,
                //   period: const Duration(seconds: 3),
                //   child: Text(
                //     "TEMPLE NAIMISHARANYA",
                //     style: TextStyle(
                //       color: Colors.white,
                //       fontSize: 18.sp,
                //       fontWeight: FontWeight.bold,
                //       letterSpacing: 0.5,
                //     ),
                //   ),
                // ),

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
                          color: Colors.white.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(28.r),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.15),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              'LOGIN',
                              style: TextStyle(
                                fontSize: 20.sp,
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
                              style: TextStyle(color: maroonDeep),
                              decoration: _fieldDecoration(
                                label: 'Phone Number',
                                icon: Icons.phone,
                              ),
                            ),
                            14.verticalSpace,
                            TextField(
                              controller: password,
                              keyboardType: TextInputType.text,
                              obscureText: authProvider.vilisble,
                              style: TextStyle(color: maroonDeep),
                              decoration: _fieldDecoration(
                                label: 'Password',
                                icon: Icons.lock,
                                suffix: IconButton(
                                  onPressed: () {
                                    authProvider.updatevisivle(
                                        authProvider.vilisble == false
                                            ? true
                                            : false);
                                  },
                                  icon: Icon(
                                    authProvider.vilisble == true
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: maroonSoft,
                                  ),
                                ),
                              ),
                            ),
                            8.verticalSpace,
                            Align(
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                        const ForgotPasswordScreen(),
                                  ));
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 4.h),
                                  child: Text(
                                    "Forgot Password?",
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600,
                                      color: gold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            20.verticalSpace,
                            ValueListenableBuilder<bool>(
                              valueListenable: isloading,
                              builder: (context, value, child) => InkWell(
                                borderRadius: BorderRadius.circular(30.r),
                                onTap: () {
                                  if (mobile.text.length == 10) {
                                    final home = context.read<HomeProvider>();
                                    final bill =
                                        context.read<BillingProvider>();

                                    isloading.value = true;
                                    if (isloading.value) {
                                      FocusScope.of(context).unfocus();
                                      authProvider.login(
                                          mobile: mobile.text,
                                          password: password.text,
                                          onSuccess: () async {
                                            await home.getprofile();
                                            // await home.getquickbill();
                                            if (!context.mounted) return;
                                            await bill
                                                .getactivebookings(context);
                                            if (!context.mounted) return;
                                            await bill.getprevbookings(context);
                                            bill.getStars();
                                            if (!context.mounted) return;
                                            Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const Home(),
                                                )).then((value) {
                                              // ignore: use_build_context_synchronously
                                              bill.getPaymentModes(context);
                                              isloading.value = false;
                                              mobile.clear();
                                              password.clear();
                                            });
                                          },
                                          onFailure: () {
                                            isloading.value = false;
                                            // Helpers.successToast(
                                            //     authProvider.errorToast ?? '');
                                          });
                                    } else {}
                                  } else {
                                    Helpers.successToast(
                                        "Please enter a valid mobile number");
                                  }
                                },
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
                                        color: Colors.black.withOpacity(0.25),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: isloading.value == true
                                      ? SizedBox(
                                          height: 22.h,
                                          width: 22.h,
                                          child:
                                              const CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2.5,
                                          ),
                                        )
                                      : Text(
                                          'Login',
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Don't have an account?",
                                  style: TextStyle(
                                    fontFamily: "SF Pro Display",
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                                ),
                                6.horizontalSpace,
                                InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => const Samsignup(),
                                    ));
                                  },
                                  child: Text(
                                    "Sign Up",
                                    style: TextStyle(
                                      fontFamily: "SF Pro Display",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w700,
                                      color: gold,
                                      decoration: TextDecoration.underline,
                                      decorationColor: gold,
                                    ),
                                  ),
                                )
                              ],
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
        );
      }),
    );
  }
}
