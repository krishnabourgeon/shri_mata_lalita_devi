// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:punnyam/common/Helper/extension.dart';
// import 'package:punnyam/samlogin.dart';
// import 'package:punnyam/samsignup.dart';
// import 'package:shimmer/shimmer.dart';

// class Samwelcomescreen extends StatefulWidget {
//   const Samwelcomescreen({super.key});

//   @override
//   State<Samwelcomescreen> createState() => _SamwelcomescreenState();
// }

// class _SamwelcomescreenState extends State<Samwelcomescreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//             toolbarHeight: 0,
//             elevation: 0,
//             systemOverlayStyle: const SystemUiOverlayStyle(
//               statusBarColor: Color.fromARGB(255, 80, 2, 2),
//               statusBarIconBrightness: Brightness.dark,
//               statusBarBrightness: Brightness.light,
//             )),
//         body: Container(
//           decoration: const BoxDecoration(
//               gradient: LinearGradient(colors: [
//             Color.fromARGB(255, 80, 2, 2),
//             // Color.fromARGB(255, 80, 2, 2),
//             Color.fromARGB(255, 146, 14, 14),
//             Colors.white,
//             Colors.white,
//           ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 children: [
//                   CarouselSlider(
//                     items: [
//                       // First image
//                       Image.asset(
//                         'assets/phototemple.png', // Replace with your image path
//                         fit: BoxFit.fill,
//                         width: double.infinity, // Full width for each image
//                       ),
//                       // Second image
//                       Image.asset(
//                         'assets/phototemple1.png', // Replace with your image path
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                       ),
//                       // Third image
//                       Image.asset(
//                         'assets/phototemple2.png', // Replace with your image path
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                       ),
//                     ],
//                     options: CarouselOptions(
//                       height: 260.h, // Height of the carousel
//                       enlargeCenterPage: true, // Enlarges the center image
//                       autoPlay: true, // Enable auto-play
//                       autoPlayInterval:
//                           const Duration(seconds: 4), // Set time for auto-play
//                       autoPlayAnimationDuration:
//                           const Duration(milliseconds: 800), // Animation speed
//                       viewportFraction:
//                           1.0, // Makes the image fit the screen width
//                     ),
//                   ),
//                   20.verticalSpace,
//                   Text(
//                     "Welcome to",
//                     style: TextStyle(
//                         color: const Color.fromARGB(255, 252, 241, 228),
//                         fontSize: 20.sp),
//                   ),
//                   Shimmer.fromColors(
//                     baseColor:
//                         const Color.fromARGB(255, 80, 2, 2), // White color
//                     highlightColor: const Color.fromARGB(
//                         255, 245, 205, 118), // Golden color
//                     period: const Duration(
//                         seconds: 3), // Duration of shimmer animation
//                     child: Text(
//                       "MAA LALITA DEVI MANDIR",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22.sp,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   Shimmer.fromColors(
//                     baseColor:
//                         const Color.fromARGB(255, 80, 2, 2), // White color
//                     highlightColor: const Color.fromARGB(255, 245, 205, 118),
//                     period: const Duration(
//                         seconds: 3), // Duration of shimmer animation
//                     child: Text(
//                       "TEMPLE NAIMISHARANYA",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22.sp,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   40.verticalSpace,
//                   InkWell(
//                     onTap: () {
//                       Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const Samloginscreen()),
//                           (route) => false);
//                     },
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 120.w),
//                       height: 50.h,
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(colors: [
//                           Color.fromARGB(255, 87, 61, 5),
//                           Color.fromARGB(255, 172, 144, 84),
//                           Color.fromARGB(255, 87, 61, 5)
//                         ]),
//                         // color: Colors.orange,
//                         borderRadius: BorderRadius.circular(30.r),
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Color.fromARGB(255, 132, 131, 131),
//                             spreadRadius: 3,
//                             blurRadius: 2,
//                             offset: Offset(2, 3),
//                           ),
//                         ],
//                       ),
//                       child: const Center(
//                           child: Text(
//                         "SIGN IN",
//                         style: TextStyle(color: Color.fromARGB(255, 80, 2, 2)),
//                       )),
//                     ).horizontalPadding(20.w),
//                   ),
//                   20.verticalSpace,
//                   InkWell(
//                     onTap: () {
//                       Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const Samsignup()),
//                           (route) => false);
//                     },
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 120.w),
//                       height: 50.h,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         border: Border.all(
//                             color: const Color.fromARGB(255, 87, 61, 5)),
//                         borderRadius: BorderRadius.circular(30.r),
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Color.fromARGB(255, 87, 61, 5),
//                             spreadRadius: 3,
//                             blurRadius: 2,
//                             offset: Offset(2, 3),
//                           ),
//                         ],
//                       ),
//                       child: const Center(
//                           child: Text(
//                         "SIGN UP",
//                         style: TextStyle(color: Color.fromARGB(255, 80, 2, 2)),
//                       )),
//                     ).horizontalPadding(20.w),
//                   )
//                 ],
//               ),
//               Column(
//                 children: [
//                   Image.asset(
//                     'assets/Artboard3.png', // Replace with your app's logo
//                     height: 50.h,
//                   ),
//                   20.verticalSpace
//                 ],
//               ),
//             ],
//           ),
//         ));
//   }
// }

import 'dart:ui';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/samlogin.dart';
import 'package:punnyam/samsignup.dart';
import 'package:shimmer/shimmer.dart';

class Samwelcomescreen extends StatefulWidget {
  const Samwelcomescreen({super.key});

  @override
  State<Samwelcomescreen> createState() => _SamwelcomescreenState();
}

class _SamwelcomescreenState extends State<Samwelcomescreen> {
  int _currentSlide = 0;

  static const List<String> _images = [
    'assets/phototemple1.png',
    'assets/phototemple2.png',
  ];

  static const Color maroon = Color.fromARGB(255, 80, 2, 2);
  static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
  static const Color gold = Color.fromARGB(255, 245, 205, 118);
  static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
  static const Color cream = Color.fromARGB(255, 252, 241, 228);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ---- Full-screen background carousel ----
          CarouselSlider(
            items: _images
                .map(
                  (path) => Image.asset(
                    path,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                )
                .toList(),
            options: CarouselOptions(
              height: double.infinity,
              viewportFraction: 1.0,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              enlargeCenterPage: false,
              onPageChanged: (index, reason) {
                setState(() => _currentSlide = index);
              },
            ),
          ),

          // ---- Darken/gradient scrim so content stays legible ----
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black38,
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black54,
                ],
                stops: [0.0, 0.25, 0.55, 1.0],
              ),
            ),
          ),

          // ---- Slide indicator dots ----
          Positioned(
            top: MediaQuery.of(context).padding.top + 16.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _images.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: _currentSlide == index ? 22.w : 7.w,
                  height: 7.h,
                  decoration: BoxDecoration(
                    color: _currentSlide == index
                        ? gold
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
            ),
          ),

          // ---- Frosted glass content panel ----
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.r),
                topRight: Radius.circular(32.r),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 24.h),
                  decoration: BoxDecoration(
                    color: maroon.withOpacity(0.15),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32.r),
                      topRight: Radius.circular(32.r),
                    ),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                      width: 1,
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Small drag-handle style accent
                        Container(
                          width: 44.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ),
                        18.verticalSpace,
                        Text(
                          "Welcome to",
                          style: TextStyle(
                            color: cream,
                            fontSize: 16.sp,
                            letterSpacing: 1.2,
                          ),
                        ),
                        6.verticalSpace,
                        Shimmer.fromColors(
                          baseColor: Colors.white,
                          highlightColor: gold,
                          period: const Duration(seconds: 3),
                          child: Text(
                            "MAA LALITA DEVI MANDIR",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24.sp,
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
                        //     textAlign: TextAlign.center,
                        //     style: TextStyle(
                        //       color: Colors.white,
                        //       fontSize: 20.sp,
                        //       fontWeight: FontWeight.bold,
                        //       letterSpacing: 0.5,
                        //     ),
                        //   ),
                        // ),
                        28.verticalSpace,

                        // ---- Sign in button ----
                        SizedBox(
                          width: double.infinity,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(30.r),
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Samloginscreen(),
                                ),
                                (route) => false,
                              );
                            },
                            child: Container(
                              height: 52.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [goldDeep, gold, goldDeep],
                                ),
                                borderRadius: BorderRadius.circular(30.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.25),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Text(
                                "SIGN IN",
                                style: TextStyle(
                                  color: maroonDeep,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ),
                        14.verticalSpace,

                        // ---- Sign up button ----
                        SizedBox(
                          width: double.infinity,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(30.r),
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Samsignup(),
                                ),
                                (route) => false,
                              );
                            },
                            child: Container(
                              height: 52.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(30.r),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.6),
                                  width: 1.2,
                                ),
                              ),
                              child: Text(
                                "SIGN UP",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ),
                        20.verticalSpace,

                        Image.asset(
                          'assets/Artboard3.png',
                          height: 40.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
