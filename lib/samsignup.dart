// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import 'package:punnyam/common/Helper/extension.dart';
// import 'package:punnyam/providers/auth_provider.dart';
// import 'package:punnyam/samlogin.dart';
// import 'package:punnyam/services/network/helpers.dart';
// import 'package:shimmer/shimmer.dart';

// class Samsignup extends StatefulWidget {
//   const Samsignup({super.key});

//   @override
//   State<Samsignup> createState() => _SamsignupState();
// }

// class _SamsignupState extends State<Samsignup> {
//   TextEditingController name = TextEditingController();
//   TextEditingController mobile = TextEditingController();
//   TextEditingController pass = TextEditingController();
//   TextEditingController conpass = TextEditingController();
//   final ValueNotifier<bool> isloading = ValueNotifier<bool>(false);

//   @override
//   Widget build(BuildContext context) {
//     final auth = context.read<AuthProvider>();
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
//       body: Container(
//         decoration: const BoxDecoration(
//             gradient: LinearGradient(colors: [
//           Colors.white,
//           Colors.white,
//           Color.fromARGB(255, 151, 44, 44),
//         ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
//         child: Column(
//           children: [
//             // Fixed header — logo + welcome text never scroll or move,
//             // even when a field below is focused and the keyboard opens.
//             20.verticalSpace,
//             Image.asset(
//               'assets/lalita-devi-logo.png', // Replace with your app's logo
//               height: 120.h,
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "Welcome to",
//                   style: TextStyle(
//                       color: const Color.fromARGB(255, 181, 122, 44),
//                       fontSize: 20.sp),
//                 ),
//               ],
//             ),
//             Shimmer.fromColors(
//               baseColor: const Color.fromARGB(255, 133, 49, 49), // White color
//               highlightColor:
//                   const Color.fromARGB(255, 245, 205, 118), // Golden color
//               period:
//                   const Duration(seconds: 3), // Duration of shimmer animation
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "LALITA DEVI",
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.bold),
//                   ),
//                 ],
//               ),
//             ),
//             Shimmer.fromColors(
//               baseColor: const Color.fromARGB(255, 133, 49, 49), // White color
//               highlightColor: const Color.fromARGB(255, 245, 205, 118),
//               period:
//                   const Duration(seconds: 3), // Duration of shimmer animation
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "TEMPLE NAIMISHARANYA",
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.bold),
//                   ),
//                 ],
//               ),
//             ),
//             // Scrollable form — only this part moves for the keyboard.
//             Expanded(
//               child: Center(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.only(
//                       bottom: MediaQuery.of(context).viewInsets.bottom),
//                   child: Container(
//                     //  width: MediaQuery.of(context).size.width * 0.85,
//                     decoration: BoxDecoration(
//                       //    color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       // boxShadow: [
//                       //   BoxShadow(
//                       //     color: Colors.black26,
//                       //     blurRadius: 10,
//                       //     offset: Offset(0, 5),
//                       //   ),
//                       // ],
//                     ),
//                     child: Consumer<AuthProvider>(
//                       builder: (context, authProvider, child) {
//                         return Column(
//                           //mainAxisSize: MainAxisSize.min,
//                           children: [
//                             15.verticalSpace,
//                             Text(
//                               'SIGN UP',
//                               style: TextStyle(
//                                   fontSize: 20.sp,
//                                   // fontWeight: FontWeight.w300,
//                                   color: const Color(0xFF001F54)
//                                   // color: Color(0xFF001F54), // Dark Blue
//                                   ),
//                             ),
//                             10.verticalSpace,
//                             TextField(
//                               controller: name,
//                               decoration: InputDecoration(
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                   borderSide: const BorderSide(
//                                     color: Color.fromARGB(255, 181, 122,
//                                         44), // Change the border color to orange
//                                     width: 2.0,
//                                   ),
//                                 ),
//                                 labelText: 'Name',
//                                 labelStyle: TextStyle(
//                                     fontSize: 13.sp,
//                                     color:
//                                         const Color.fromARGB(255, 111, 82, 43)),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                                 prefixIcon: const Icon(Icons.person,
//                                     color: Color(0xFF001F54)),
//                               ),
//                             ),
//                             10.verticalSpace,
//                             TextField(
//                               controller: mobile,
//                               keyboardType: TextInputType.number,
//                               decoration: InputDecoration(
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                   borderSide: const BorderSide(
//                                     color: Color.fromARGB(255, 181, 122,
//                                         44), // Change the border color to orange
//                                     width: 2.0,
//                                   ),
//                                 ),
//                                 labelText: 'Phone Number',
//                                 labelStyle: TextStyle(
//                                     fontSize: 13.sp,
//                                     color:
//                                         const Color.fromARGB(255, 111, 82, 43)),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                                 prefixIcon: const Icon(Icons.phone,
//                                     color: Color(0xFF001F54)),
//                               ),
//                             ),
//                             10.verticalSpace,
//                             TextField(
//                               controller: pass,
//                               decoration: InputDecoration(
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(30),
//                                     borderSide: const BorderSide(
//                                       color: Color.fromARGB(255, 181, 122,
//                                           44), // Change the border color to orange
//                                       width: 2.0,
//                                     ),
//                                   ),
//                                   labelText: 'Password',
//                                   labelStyle: TextStyle(
//                                       fontSize: 13.sp,
//                                       color: const Color.fromARGB(
//                                           255, 111, 82, 43)),
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(30),
//                                   ),
//                                   prefixIcon: const Icon(Icons.lock,
//                                       color: Color(0xFF001F54)),
//                                   suffixIcon: IconButton(
//                                       onPressed: () {
//                                         authProvider.updatevisivle1(
//                                             authProvider.vilisble1 == false
//                                                 ? true
//                                                 : false);
//                                       },
//                                       icon: Icon(
//                                         authProvider.vilisble1 == true
//                                             ? Icons.visibility_off
//                                             : Icons.visibility,
//                                         color: Colors.black,
//                                       ))),
//                               obscureText: authProvider.vilisble1,
//                             ),
//                             10.verticalSpace,
//                             TextField(
//                               controller: conpass,
//                               decoration: InputDecoration(
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(30),
//                                     borderSide: const BorderSide(
//                                       color: Color.fromARGB(255, 181, 122,
//                                           44), // Change the border color to orange
//                                       width: 2.0,
//                                     ),
//                                   ),
//                                   labelText: 'Confirm Password',
//                                   labelStyle: TextStyle(
//                                       fontSize: 13.sp,
//                                       color: const Color.fromARGB(
//                                           255, 111, 82, 43)),
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(30),
//                                   ),
//                                   prefixIcon: const Icon(Icons.lock,
//                                       color: Color(0xFF001F54)),
//                                   suffixIcon: IconButton(
//                                       onPressed: () {
//                                         authProvider.updatevisivle2(
//                                             authProvider.vilisble2 == false
//                                                 ? true
//                                                 : false);
//                                       },
//                                       icon: Icon(
//                                         authProvider.vilisble2 == true
//                                             ? Icons.visibility_off
//                                             : Icons.visibility,
//                                         color: Colors.black,
//                                       ))),
//                               obscureText: authProvider.vilisble2,
//                             ),
//                             20.verticalSpace,
//                             ValueListenableBuilder<bool>(
//                               valueListenable: isloading,
//                               builder: (context, value, child) => InkWell(
//                                 onTap: () {
//                                   if (name.text.isNotEmpty &&
//                                       pass.text.isNotEmpty &&
//                                       conpass.text.isNotEmpty) {
//                                     if (pass.text == conpass.text) {
//                                       isloading.value = true;
//                                       if (isloading.value) {
//                                         FocusScope.of(context).unfocus();
//                                         auth.signup(
//                                             mobile: mobile.text,
//                                             name: name.text,
//                                             pass: pass.text,
//                                             conpass: conpass.text,
//                                             onSuccess: () => Navigator.push(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           const Samloginscreen(),
//                                                     )).then((value) {
//                                                   isloading.value = false;
//                                                   mobile.clear();
//                                                 }),
//                                             onFailure: () {
//                                               isloading.value = false;
//                                               // Helpers.successToast(
//                                               //     auth.errorToast ?? '');
//                                             });
//                                       } else {
//                                         isloading.value = false;
//                                       }
//                                     } else {
//                                       isloading.value = false;
//                                       Helpers.successToast(
//                                           "The passwords you entered do not match. Please try again.");
//                                     }
//                                   } else {
//                                     isloading.value = false;
//                                     Helpers.successToast("Field is empty");
//                                   }
//                                 },
//                                 child: Container(
//                                   width: double.infinity, // Full width
//                                   padding: EdgeInsets.symmetric(
//                                       vertical: 15.h), // Vertical padding
//                                   decoration: BoxDecoration(
//                                     gradient: const LinearGradient(colors: [
//                                       Color.fromARGB(255, 87, 61, 5),
//                                       Color.fromARGB(255, 172, 144, 84),
//                                       Color.fromARGB(255, 87, 61, 5)
//                                       // Color.fromARGB(255, 87, 61, 5),
//                                       // Color.fromARGB(255, 87, 61, 5),
//                                     ]),
//                                     // color: const Color.fromARGB(
//                                     //     255, 181, 122, 44), // Button color
//                                     borderRadius: BorderRadius.circular(
//                                         30), // Rounded corners
//                                   ),
//                                   child: Center(
//                                     child: isloading.value
//                                         ? const CircularProgressIndicator(
//                                             color: Colors.white,
//                                           )
//                                         : Text(
//                                             'Sign Up',
//                                             style: TextStyle(
//                                               fontSize: 18.sp,
//                                               color: Colors.white, // Text color
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             10.verticalSpace,
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text(
//                                   "If you already have an account ?",
//                                   style: TextStyle(
//                                       fontFamily: "SF Pro Display",
//                                       fontSize: 13.sp,
//                                       fontWeight: FontWeight.w500,
//                                       color: Colors.white),
//                                 ),
//                                 InkWell(
//                                   onTap: () {
//                                     Navigator.of(context)
//                                         .push(MaterialPageRoute(
//                                       builder: (context) =>
//                                           const Samloginscreen(),
//                                     ));
//                                   },
//                                   child: Text(
//                                     "Login",
//                                     style: TextStyle(
//                                         fontFamily: "SF Pro Display",
//                                         fontSize: 14.sp,
//                                         fontWeight: FontWeight.w500,
//                                         color: const Color.fromARGB(
//                                             255, 231, 148, 65)),
//                                   ),
//                                 )
//                               ],
//                             ),
//                           ],
//                         ).horizontalPadding(20.w);
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/providers/auth_provider.dart';
import 'package:punnyam/samlogin.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:shimmer/shimmer.dart';

class Samsignup extends StatefulWidget {
  const Samsignup({super.key});

  @override
  State<Samsignup> createState() => _SamsignupState();
}

class _SamsignupState extends State<Samsignup> {
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController conpass = TextEditingController();
  final ValueNotifier<bool> isloading = ValueNotifier<bool>(false);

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
      labelText: label,
      labelStyle: TextStyle(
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
    final auth = context.read<AuthProvider>();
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
              14.verticalSpace,
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.15),
                  ),
                ),
                child: Image.asset(
                  'assets/lalita-devi-logo.png',
                  height: 76.h,
                ),
              ),
              10.verticalSpace,
              Text(
                "Welcome to",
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
                  "LALITA DEVI",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.white,
                highlightColor: gold,
                period: const Duration(seconds: 3),
                child: Text(
                  "TEMPLE NAIMISHARANYA",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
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
                    padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(24.w, 26.h, 24.w, 24.h),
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
                      child: Consumer<AuthProvider>(
                        builder: (context, authProvider, child) {
                          return Column(
                            children: [
                              Text(
                                'SIGN UP',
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
                              20.verticalSpace,
                              TextField(
                                controller: name,
                                style: TextStyle(color: maroonDeep),
                                decoration: _fieldDecoration(
                                  label: 'Name',
                                  icon: Icons.person,
                                ),
                              ),
                              12.verticalSpace,
                              TextField(
                                controller: mobile,
                                keyboardType: TextInputType.number,
                                style: TextStyle(color: maroonDeep),
                                decoration: _fieldDecoration(
                                  label: 'Phone Number',
                                  icon: Icons.phone,
                                ),
                              ),
                              12.verticalSpace,
                              TextField(
                                controller: pass,
                                obscureText: authProvider.vilisble1,
                                style: TextStyle(color: maroonDeep),
                                decoration: _fieldDecoration(
                                  label: 'Password',
                                  icon: Icons.lock,
                                  suffix: IconButton(
                                    onPressed: () {
                                      authProvider.updatevisivle1(
                                          authProvider.vilisble1 == false
                                              ? true
                                              : false);
                                    },
                                    icon: Icon(
                                      authProvider.vilisble1 == true
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: maroonSoft,
                                    ),
                                  ),
                                ),
                              ),
                              12.verticalSpace,
                              TextField(
                                controller: conpass,
                                obscureText: authProvider.vilisble2,
                                style: TextStyle(color: maroonDeep),
                                decoration: _fieldDecoration(
                                  label: 'Confirm Password',
                                  icon: Icons.lock,
                                  suffix: IconButton(
                                    onPressed: () {
                                      authProvider.updatevisivle2(
                                          authProvider.vilisble2 == false
                                              ? true
                                              : false);
                                    },
                                    icon: Icon(
                                      authProvider.vilisble2 == true
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: maroonSoft,
                                    ),
                                  ),
                                ),
                              ),
                              26.verticalSpace,
                              ValueListenableBuilder<bool>(
                                valueListenable: isloading,
                                builder: (context, value, child) => InkWell(
                                  borderRadius: BorderRadius.circular(30.r),
                                  onTap: () {
                                    if (name.text.isNotEmpty &&
                                        pass.text.isNotEmpty &&
                                        conpass.text.isNotEmpty) {
                                      if (pass.text == conpass.text) {
                                        isloading.value = true;
                                        if (isloading.value) {
                                          FocusScope.of(context).unfocus();
                                          auth.signup(
                                              mobile: mobile.text,
                                              name: name.text,
                                              pass: pass.text,
                                              conpass: conpass.text,
                                              onSuccess: () => Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            const Samloginscreen(),
                                                      )).then((value) {
                                                    isloading.value = false;
                                                    mobile.clear();
                                                  }),
                                              onFailure: () {
                                                isloading.value = false;
                                                // Helpers.successToast(
                                                //     auth.errorToast ?? '');
                                              });
                                        } else {
                                          isloading.value = false;
                                        }
                                      } else {
                                        isloading.value = false;
                                        Helpers.successToast(
                                            "The passwords you entered do not match. Please try again.");
                                      }
                                    } else {
                                      isloading.value = false;
                                      Helpers.successToast("Field is empty");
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
                                      borderRadius:
                                          BorderRadius.circular(30.r),
                                      boxShadow: [
                                        BoxShadow(
                                          color:
                                              Colors.black.withOpacity(0.25),
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: isloading.value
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
                                            'Sign Up',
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
                              18.verticalSpace,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Already have an account?",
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
                                        builder: (context) =>
                                            const Samloginscreen(),
                                      ));
                                    },
                                    child: Text(
                                      "Login",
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
                          );
                        },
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