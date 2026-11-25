// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:flutter_svg/svg.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:provider/provider.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import 'package:shimmer/shimmer.dart';

// // import 'package:punnyam/providers/home_provider.dart';
// // import 'package:punnyam/providers/billing_provider.dart';
// // import 'package:punnyam/services/network/app_config.dart';
// // import 'package:punnyam/services/shared_preference_helper.dart';
// // import 'package:punnyam/screens/billing/billing.dart';
// // import 'package:punnyam/samlogin.dart';
// // import 'package:punnyam/common/Helper/extension.dart';

// // class Home extends StatelessWidget {
// //   const Home({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     final model = context.watch<HomeProvider>();
// //     bool val = Platform.isAndroid;

// //     // 🔹 Use old working logic for version check
// //     final bool isVersionMatched = val
// //         ? (model.versiondata?.androidVersion == AppConfig.andversion)
// //         : (model.versiondata?.iosVersion == AppConfig.iosversion);

// //     return Scaffold(
// //       resizeToAvoidBottomInset: true,
// //       backgroundColor: Colors.white,

// //       // 🔹 FORCE UPDATE SHEET
// //       bottomSheet: !isVersionMatched
// //           ? Container(
// //               width: double.infinity,
// //               padding: EdgeInsets.all(24.w),
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(20.r),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     // ignore: deprecated_member_use
// //                     color: Colors.black.withOpacity(0.08),
// //                     blurRadius: 25.r,
// //                     spreadRadius: 2,
// //                     offset: const Offset(0, 10),
// //                   ),
// //                 ],
// //               ),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   /// 🔥 Top Icon + Title Row
// //                   Row(
// //                     children: [
// //                       Container(
// //                         height: 50.h,
// //                         width: 50.w,
// //                         decoration: BoxDecoration(
// //                           color: const Color(0xFFFFF3CD),
// //                           borderRadius: BorderRadius.circular(14.r),
// //                         ),
// //                         child: const Icon(
// //                           Icons.system_update_alt_rounded,
// //                           color: Colors.orange,
// //                           size: 28,
// //                         ),
// //                       ),
// //                       16.horizontalSpace,
// //                       Expanded(
// //                         child: Text(
// //                           "Update Available",
// //                           style: GoogleFonts.inter(
// //                             fontSize: 20.sp,
// //                             fontWeight: FontWeight.w700,
// //                             color: Colors.black87,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),

// //                   18.verticalSpace,

// //                   /// 📄 Description
// //                   Text(
// //                     "A new version of the app is available. Please update to continue using all features smoothly and securely.",
// //                     style: GoogleFonts.inter(
// //                       fontSize: 14.sp,
// //                       height: 1.5,
// //                       color: Colors.grey.shade600,
// //                     ),
// //                   ),

// //                   24.verticalSpace,

// //                   /// 🏪 Store Row
// //                   Container(
// //                     padding:
// //                         EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey.shade100,
// //                       borderRadius: BorderRadius.circular(12.r),
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         SizedBox(
// //                           height: 28.h,
// //                           width: 28.w,
// //                           child: SvgPicture.asset(
// //                             val == false
// //                                 ? "assets/appstore.svg"
// //                                 : "assets/google_play.svg",
// //                             fit: BoxFit.contain,
// //                           ),
// //                         ),
// //                         10.horizontalSpace,
// //                         Text(
// //                           val == false
// //                               ? "Available on App Store"
// //                               : "Available on Google Play",
// //                           style: GoogleFonts.inter(
// //                             fontSize: 15.sp,
// //                             fontWeight: FontWeight.w600,
// //                             color: Colors.black87,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   30.verticalSpace,

// //                   /// 🚀 Update Button
// //                   SizedBox(
// //                     width: double.infinity,
// //                     height: 48.h,
// //                     child: ElevatedButton(
// //                       style: ElevatedButton.styleFrom(
// //                         elevation: 0,
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(14.r),
// //                         ),
// //                         padding: EdgeInsets.zero,
// //                       ),
// //                       onPressed: () async {
// //                         final url = val
// //                             ? "https://play.google.com/store/apps/details?id=com.kadampuzha.customerapp"
// //                             : "https://apps.apple.com/in/app/mpc-lab/id6752376522";

// //                         await launchUrl(
// //                           Uri.parse(url),
// //                           mode: LaunchMode.externalApplication,
// //                         );
// //                       },
// //                       child: Ink(
// //                         decoration: BoxDecoration(
// //                           gradient: const LinearGradient(
// //                             colors: [
// //                               Color(0xFF6A11CB),
// //                               Color(0xFF2575FC),
// //                             ],
// //                           ),
// //                           borderRadius: BorderRadius.circular(14.r),
// //                         ),
// //                         child: Center(
// //                           child: Text(
// //                             "Update Now",
// //                             style: GoogleFonts.inter(
// //                               fontSize: 16.sp,
// //                               fontWeight: FontWeight.w600,
// //                               color: Colors.white,
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             )
// //           : null,
// //       body: IgnorePointer(
// //         ignoring: !isVersionMatched,
// //         child: Column(
// //           children: [
// //             AppBar(toolbarHeight: 0, elevation: 0),
// //             Expanded(
// //               child: SingleChildScrollView(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Image.asset(
// //                       'assets/lalita-devi-logo.png',
// //                       height: 260.h,
// //                       width: double.infinity,
// //                       fit: BoxFit.fill,
// //                     ),
// //                     20.verticalSpace,
// //                     Text("Hi, ${AppConfig.customerName ?? ''}",
// //                         style: GoogleFonts.inter(
// //                             fontSize: 18.sp, fontWeight: FontWeight.w500)),
// //                     10.verticalSpace,
// //                     Shimmer.fromColors(
// //                       baseColor: const Color.fromARGB(255, 133, 49, 49),
// //                       highlightColor: const Color.fromARGB(255, 245, 205, 118),
// //                       period: const Duration(seconds: 3),
// //                       child: Row(
// //                         children: [
// //                           Text(
// //                             "MAA LALITA DEVI MANDIR",
// //                             style: TextStyle(
// //                                 color: Colors.white,
// //                                 fontSize: 24.sp,
// //                                 fontWeight: FontWeight.bold),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     Shimmer.fromColors(
// //                       baseColor: const Color.fromARGB(255, 133, 49, 49),
// //                       highlightColor: const Color.fromARGB(255, 245, 205, 118),
// //                       period: const Duration(seconds: 3),
// //                       child: Text(
// //                         "TEMPLE NAIMISHARANYA",
// //                         style: TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 24.sp,
// //                             fontWeight: FontWeight.bold),
// //                       ),
// //                     ),
// //                     30.verticalSpace,
// //                     Row(
// //                       children: [
// //                         Expanded(child: _poojaCard(context)),
// //                         20.horizontalSpace,
// //                         Expanded(child: _bookingCard(context)),
// //                       ],
// //                     ),
// //                     40.verticalSpace,
// //                   ],
// //                 ).horizontalPadding(20.w),
// //               ),
// //             ),
// //             Padding(
// //               padding: EdgeInsets.only(
// //                 left: 20,
// //                 right: 20,
// //                 bottom: MediaQuery.of(context).padding.bottom + 12,
// //               ),
// //               child: SizedBox(
// //                 width: double.infinity,
// //                 height: 52,
// //                 child: ElevatedButton.icon(
// //                   onPressed: () => logoutdialog(context: context),
// //                   icon: const Icon(Icons.logout, color: Colors.white),
// //                   label: const Text("Logout",
// //                       style:
// //                           TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.red.shade700,
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(14),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _poojaCard(BuildContext context) {
// //     return InkWell(
// //       onTap: () {
// //         context.read<BillingProvider>()
// //           ..clearValues()
// //           ..getInitialDataList();
// //         Navigator.push(
// //             context, MaterialPageRoute(builder: (_) => const Billing()));
// //       },
// //       child: Container(
// //         height: 170.h,
// //         decoration: BoxDecoration(
// //           gradient: const LinearGradient(colors: [
// //             Color.fromARGB(255, 80, 2, 2),
// //             Color.fromARGB(255, 80, 2, 2),
// //           ]),
// //           borderRadius: BorderRadius.circular(14.r),
// //         ),
// //         child: Center(
// //           child: Text("Book Pooja",
// //               style: GoogleFonts.inter(
// //                   fontSize: 16.sp,
// //                   color: Colors.white,
// //                   fontWeight: FontWeight.w600)),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _bookingCard(BuildContext context) {
// //     return InkWell(
// //       onTap: () => context.read<HomeProvider>().navigationSwitch(context, 1),
// //       child: Container(
// //         height: 170.h,
// //         decoration: BoxDecoration(
// //           color: const Color.fromARGB(255, 181, 122, 44),
// //           borderRadius: BorderRadius.circular(14.r),
// //         ),
// //         child: Center(
// //           child: Text("My Bookings",
// //               style: GoogleFonts.inter(
// //                   fontSize: 16.sp,
// //                   color: Colors.white,
// //                   fontWeight: FontWeight.w600)),
// //         ),
// //       ),
// //     );
// //   }

// //   Future<void> logoutdialog({required BuildContext context}) async {
// //     await SharedPreferenceHelper.clearWholeData();
// //     if (context.mounted) {
// //       Navigator.pushAndRemoveUntil(
// //           context,
// //           MaterialPageRoute(builder: (_) => const Samloginscreen()),
// //           (_) => false);
// //     }
// //   }
// // }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:shimmer/shimmer.dart';

// import 'package:punnyam/providers/home_provider.dart';
// import 'package:punnyam/providers/billing_provider.dart';
// import 'package:punnyam/services/network/app_config.dart';
// import 'package:punnyam/services/shared_preference_helper.dart';
// import 'package:punnyam/screens/billing/billing.dart';
// import 'package:punnyam/samlogin.dart';
// import 'package:punnyam/common/Helper/extension.dart';

// class Home extends StatelessWidget {
//   const Home({super.key});

//   static const Color maroon = Color.fromARGB(255, 80, 2, 2);
//   static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
//   static const Color maroonSoft = Color.fromARGB(255, 133, 49, 49);
//   static const Color gold = Color.fromARGB(255, 245, 205, 118);
//   static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
//   static const Color goldDark = Color.fromARGB(255, 87, 61, 5);
//   static const Color cream = Color.fromARGB(255, 252, 241, 228);
//   static const Color pageBg = Color.fromARGB(255, 250, 246, 240);

//   @override
//   Widget build(BuildContext context) {
//     final model = context.watch<HomeProvider>();
//     bool val = Platform.isAndroid;

//     // 🔹 Use old working logic for version check
//     final bool isVersionMatched = val
//         ? (model.versiondata?.androidVersion == AppConfig.andversion)
//         : (model.versiondata?.iosVersion == AppConfig.iosversion);

//     return Scaffold(
//       resizeToAvoidBottomInset: true,
//       backgroundColor: pageBg,

//       // 🔹 FORCE UPDATE SHEET
//       bottomSheet: !isVersionMatched
//           ? Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(24.w),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(24.r),
//                 boxShadow: [
//                   BoxShadow(
//                     // ignore: deprecated_member_use
//                     color: Colors.black.withOpacity(0.1),
//                     blurRadius: 25.r,
//                     spreadRadius: 2,
//                     offset: const Offset(0, 10),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// 🔥 Top Icon + Title Row
//                   Row(
//                     children: [
//                       Container(
//                         height: 50.h,
//                         width: 50.w,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [gold.withOpacity(0.35), goldDeep.withOpacity(0.35)],
//                           ),
//                           borderRadius: BorderRadius.circular(14.r),
//                         ),
//                         child: Icon(
//                           Icons.system_update_alt_rounded,
//                           color: goldDark,
//                           size: 28,
//                         ),
//                       ),
//                       16.horizontalSpace,
//                       Expanded(
//                         child: Text(
//                           "Update Available",
//                           style: GoogleFonts.inter(
//                             fontSize: 20.sp,
//                             fontWeight: FontWeight.w700,
//                             color: maroonDeep,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),

//                   18.verticalSpace,

//                   /// 📄 Description
//                   Text(
//                     "A new version of the app is available. Please update to continue using all features smoothly and securely.",
//                     style: GoogleFonts.inter(
//                       fontSize: 14.sp,
//                       height: 1.5,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),

//                   24.verticalSpace,

//                   /// 🏪 Store Row
//                   Container(
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       borderRadius: BorderRadius.circular(12.r),
//                     ),
//                     child: Row(
//                       children: [
//                         SizedBox(
//                           height: 28.h,
//                           width: 28.w,
//                           child: SvgPicture.asset(
//                             val == false
//                                 ? "assets/appstore.svg"
//                                 : "assets/google_play.svg",
//                             fit: BoxFit.contain,
//                           ),
//                         ),
//                         10.horizontalSpace,
//                         Text(
//                           val == false
//                               ? "Available on App Store"
//                               : "Available on Google Play",
//                           style: GoogleFonts.inter(
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   30.verticalSpace,

//                   /// 🚀 Update Button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 48.h,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30.r),
//                         ),
//                         padding: EdgeInsets.zero,
//                       ),
//                       onPressed: () async {
//                         final url = val
//                             ? "https://play.google.com/store/apps/details?id=com.kadampuzha.customerapp"
//                             : "https://apps.apple.com/in/app/mpc-lab/id6752376522";

//                         await launchUrl(
//                           Uri.parse(url),
//                           mode: LaunchMode.externalApplication,
//                         );
//                       },
//                       child: Ink(
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [goldDark, goldDeep, goldDark],
//                           ),
//                           borderRadius: BorderRadius.circular(30.r),
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Update Now",
//                             style: GoogleFonts.inter(
//                               fontSize: 16.sp,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : null,
//       body: IgnorePointer(
//         ignoring: !isVersionMatched,
//         child: Column(
//           children: [
//             AppBar(
//               toolbarHeight: 0,
//               elevation: 0,
//               backgroundColor: maroon,
//               systemOverlayStyle: const SystemUiOverlayStyle(
//                 statusBarColor: Colors.transparent,
//                 statusBarIconBrightness: Brightness.light,
//                 statusBarBrightness: Brightness.dark,
//               ),
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // ---- Hero header ----
//                     Container(
//                       width: double.infinity,
//                       padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [maroon, maroonDeep],
//                         ),
//                         borderRadius: BorderRadius.only(
//                           bottomLeft: Radius.circular(32.r),
//                           bottomRight: Radius.circular(32.r),
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 padding: EdgeInsets.all(6.w),
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.white.withOpacity(0.08),
//                                   border: Border.all(
//                                     color: Colors.white.withOpacity(0.18),
//                                   ),
//                                 ),
//                                 child: ClipOval(
//                                   child: Image.asset(
//                                     'assets/lalita-devi-logo.png',
//                                     height: 56.h,
//                                     width: 56.h,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                               14.horizontalSpace,
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "Hi, ${AppConfig.customerName ?? ''}",
//                                       style: GoogleFonts.inter(
//                                         fontSize: 15.sp,
//                                         fontWeight: FontWeight.w500,
//                                         color: cream,
//                                       ),
//                                     ),
//                                     2.verticalSpace,
//                                     Text(
//                                       "Welcome back 🙏",
//                                       style: GoogleFonts.inter(
//                                         fontSize: 12.sp,
//                                         color: Colors.white.withOpacity(0.6),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           22.verticalSpace,
//                           Shimmer.fromColors(
//                             baseColor: Colors.white,
//                             highlightColor: gold,
//                             period: const Duration(seconds: 3),
//                             child: Text(
//                               "MAA LALITA DEVI MANDIR",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 24.sp,
//                                 fontWeight: FontWeight.bold,
//                                 letterSpacing: 0.5,
//                               ),
//                             ),
//                           ),
//                           Shimmer.fromColors(
//                             baseColor: Colors.white,
//                             highlightColor: gold,
//                             period: const Duration(seconds: 3),
//                             child: Text(
//                               "TEMPLE NAIMISHARANYA",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 19.sp,
//                                 fontWeight: FontWeight.bold,
//                                 letterSpacing: 0.5,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // ---- Quick actions ----
//                     Padding(
//                       padding: EdgeInsets.fromLTRB(20.w, 26.h, 20.w, 0),
//                       child: Text(
//                         "Quick actions",
//                         style: GoogleFonts.inter(
//                           fontSize: 15.sp,
//                           fontWeight: FontWeight.w700,
//                           color: maroonDeep,
//                         ),
//                       ),
//                     ),
//                     14.verticalSpace,
//                     Row(
//                       children: [
//                         Expanded(child: _poojaCard(context)),
//                         14.horizontalSpace,
//                         Expanded(child: _bookingCard(context)),
//                       ],
//                     ).horizontalPadding(20.w),
//                     40.verticalSpace,
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 12,
//                     offset: const Offset(0, -4),
//                   ),
//                 ],
//               ),
//               padding: EdgeInsets.only(
//                 left: 20.w,
//                 right: 20.w,
//                 top: 14.h,
//                 bottom: MediaQuery.of(context).padding.bottom + 12.h,
//               ),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 52.h,
//                 child: ElevatedButton.icon(
//                   onPressed: () => logoutdialog(context: context),
//                   icon: Icon(Icons.logout_rounded, color: Colors.white, size: 20.sp),
//                   label: Text("Logout",
//                       style: GoogleFonts.inter(
//                           fontSize: 16.sp, fontWeight: FontWeight.w700)),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFC0392B),
//                     foregroundColor: Colors.white,
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30.r),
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

//   Widget _poojaCard(BuildContext context) {
//     return InkWell(
//       borderRadius: BorderRadius.circular(20.r),
//       onTap: () {
//         context.read<BillingProvider>()
//           ..clearValues()
//           ..getInitialDataList();
//         Navigator.push(
//             context, MaterialPageRoute(builder: (_) => const Billing()));
//       },
//       child: Container(
//         height: 150.h,
//         padding: EdgeInsets.all(16.w),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [maroon, maroonDeep],
//           ),
//           borderRadius: BorderRadius.circular(20.r),
//           boxShadow: [
//             BoxShadow(
//               color: maroon.withOpacity(0.35),
//               blurRadius: 14,
//               offset: const Offset(0, 8),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Container(
//               padding: EdgeInsets.all(10.w),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.12),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(Icons.volunteer_activism_rounded,
//                   color: gold, size: 22.sp),
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("Book Pooja",
//                     style: GoogleFonts.inter(
//                         fontSize: 16.sp,
//                         color: Colors.white,
//                         fontWeight: FontWeight.w700)),
//                 4.verticalSpace,
//                 Text("Reserve a ritual",
//                     style: GoogleFonts.inter(
//                         fontSize: 11.sp,
//                         color: Colors.white.withOpacity(0.7))),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _bookingCard(BuildContext context) {
//     return InkWell(
//       borderRadius: BorderRadius.circular(20.r),
//       onTap: () => context.read<HomeProvider>().navigationSwitch(context, 1),
//       child: Container(
//         height: 150.h,
//         padding: EdgeInsets.all(16.w),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [goldDeep, goldDark],
//           ),
//           borderRadius: BorderRadius.circular(20.r),
//           boxShadow: [
//             BoxShadow(
//               color: goldDeep.withOpacity(0.35),
//               blurRadius: 14,
//               offset: const Offset(0, 8),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Container(
//               padding: EdgeInsets.all(10.w),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.16),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(Icons.receipt_long_rounded,
//                   color: Colors.white, size: 22.sp),
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("My Bookings",
//                     style: GoogleFonts.inter(
//                         fontSize: 16.sp,
//                         color: Colors.white,
//                         fontWeight: FontWeight.w700)),
//                 4.verticalSpace,
//                 Text("View your history",
//                     style: GoogleFonts.inter(
//                         fontSize: 11.sp,
//                         color: Colors.white.withOpacity(0.85))),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> logoutdialog({required BuildContext context}) async {
//     await SharedPreferenceHelper.clearWholeData();
//     if (context.mounted) {
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => const Samloginscreen()),
//           (_) => false);
//     }
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shimmer/shimmer.dart';

import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/services/network/app_config.dart';
import 'package:punnyam/services/shared_preference_helper.dart';
import 'package:punnyam/screens/billing/billing.dart';
import 'package:punnyam/screens/donation/donation_screen.dart';
import 'package:punnyam/samlogin.dart';
import 'package:punnyam/common/Helper/extension.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  static const Color maroon = Color.fromARGB(255, 80, 2, 2);
  static const Color maroonDeep = Color.fromARGB(255, 50, 1, 1);
  static const Color maroonSoft = Color.fromARGB(255, 133, 49, 49);
  static const Color gold = Color.fromARGB(255, 245, 205, 118);
  static const Color goldDeep = Color.fromARGB(255, 172, 144, 84);
  static const Color goldDark = Color.fromARGB(255, 87, 61, 5);
  static const Color cream = Color.fromARGB(255, 252, 241, 228);
  static const Color pageBg = Color.fromARGB(255, 250, 246, 240);

  // 🔴 Live Darshan stream URL — replace with the actual link
  static const String liveDarshanUrl =
      "https://live-darshan-punnyam.infranexis.com/embed/darshan/cam1?key=fDD0sebhCGa3tphXvVNWBKZbl0bpRt1l";

  @override
  Widget build(BuildContext context) {
    final model = context.watch<HomeProvider>();
    bool val = Platform.isAndroid;

    // 🔹 Use old working logic for version check
    final bool isVersionMatched = val
        ? (model.versiondata?.androidVersion == AppConfig.andversion)
        : (model.versiondata?.iosVersion == AppConfig.iosversion);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: pageBg,

      // 🔹 FORCE UPDATE SHEET
      bottomSheet: !isVersionMatched
          ? Container(
              width: double.infinity,
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 25.r,
                    spreadRadius: 2,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔥 Top Icon + Title Row
                  Row(
                    children: [
                      Container(
                        height: 50.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              gold.withOpacity(0.35),
                              goldDeep.withOpacity(0.35)
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Icon(
                          Icons.system_update_alt_rounded,
                          color: goldDark,
                          size: 28,
                        ),
                      ),
                      16.horizontalSpace,
                      Expanded(
                        child: Text(
                          "Update Available",
                          style: GoogleFonts.inter(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: maroonDeep,
                          ),
                        ),
                      ),
                    ],
                  ),

                  18.verticalSpace,

                  /// 📄 Description
                  Text(
                    "A new version of the app is available. Please update to continue using all features smoothly and securely.",
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      height: 1.5,
                      color: Colors.grey.shade600,
                    ),
                  ),

                  24.verticalSpace,

                  /// 🏪 Store Row
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 28.h,
                          width: 28.w,
                          child: SvgPicture.asset(
                            val == false
                                ? "assets/appstore.svg"
                                : "assets/google_play.svg",
                            fit: BoxFit.contain,
                          ),
                        ),
                        10.horizontalSpace,
                        Text(
                          val == false
                              ? "Available on App Store"
                              : "Available on Google Play",
                          style: GoogleFonts.inter(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  30.verticalSpace,

                  /// 🚀 Update Button
                  SizedBox(
                    width: double.infinity,
                    height: 48.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () async {
                        final url = val
                            ? "https://play.google.com/store/apps/details?id=com.kadampuzha.customerapp"
                            : "https://apps.apple.com/in/app/mpc-lab/id6752376522";

                        await launchUrl(
                          Uri.parse(url),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [goldDark, goldDeep, goldDark],
                          ),
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: Center(
                          child: Text(
                            "Update Now",
                            style: GoogleFonts.inter(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
      body: IgnorePointer(
        ignoring: !isVersionMatched,
        child: Column(
          children: [
            AppBar(
              toolbarHeight: 0,
              elevation: 0,
              backgroundColor: maroon,
              systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.dark,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---- Hero header ----
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [maroon, maroonDeep],
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(32.r),
                          bottomRight: Radius.circular(32.r),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(6.w),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.08),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.18),
                                  ),
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/lalita-devi-logo.png',
                                    height: 56.h,
                                    width: 56.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              14.horizontalSpace,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Hi, ${AppConfig.customerName ?? ''}",
                                      style: GoogleFonts.inter(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w500,
                                        color: cream,
                                      ),
                                    ),
                                    2.verticalSpace,
                                    Text(
                                      "Welcome back 🙏",
                                      style: GoogleFonts.inter(
                                        fontSize: 12.sp,
                                        color: Colors.white.withOpacity(0.6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          22.verticalSpace,
                          Shimmer.fromColors(
                            baseColor: Colors.white,
                            highlightColor: gold,
                            period: const Duration(seconds: 3),
                            child: Text(
                              "MAA LALITA DEVI MANDIR",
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
                          //     style: TextStyle(
                          //       color: Colors.white,
                          //       fontSize: 19.sp,
                          //       fontWeight: FontWeight.bold,
                          //       letterSpacing: 0.5,
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),

                    // ---- Quick actions ----
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 26.h, 20.w, 0),
                      child: Text(
                        "Quick actions",
                        style: GoogleFonts.inter(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: maroonDeep,
                        ),
                      ),
                    ),
                    14.verticalSpace,
                    Row(
                      children: [
                        Expanded(child: _poojaCard(context)),
                        14.horizontalSpace,
                        Expanded(child: _bookingCard(context)),
                      ],
                    ).horizontalPadding(20.w),
                    20.verticalSpace,
                    _donateCard(context).horizontalPadding(20.w),
                    20.verticalSpace,
                    _liveDarshanCard(context).horizontalPadding(20.w),
                    40.verticalSpace,
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 14.h,
                bottom: MediaQuery.of(context).padding.bottom + 12.h,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton.icon(
                  onPressed: () => logoutdialog(context: context),
                  icon: Icon(Icons.logout_rounded,
                      color: Colors.white, size: 20.sp),
                  label: Text("Logout",
                      style: GoogleFonts.inter(
                          fontSize: 16.sp, fontWeight: FontWeight.w700)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: maroon,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _poojaCard(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: () {
        context.read<BillingProvider>()
          ..clearValues()
          ..getInitialDataList();
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const Billing()));
      },
      child: Container(
        height: 150.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [maroon, maroonDeep],
          ),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: maroon.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.volunteer_activism_rounded,
                  color: gold, size: 22.sp),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Book Pooja",
                    style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w700)),
                4.verticalSpace,
                Text("Reserve a ritual",
                    style: GoogleFonts.inter(
                        fontSize: 11.sp, color: Colors.white.withOpacity(0.7))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingCard(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: () => context.read<HomeProvider>().navigationSwitch(context, 1),
      child: Container(
        height: 150.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [goldDeep, goldDark],
          ),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: goldDeep.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.receipt_long_rounded,
                  color: Colors.white, size: 22.sp),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("My Bookings",
                    style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w700)),
                4.verticalSpace,
                Text("View your history",
                    style: GoogleFonts.inter(
                        fontSize: 11.sp,
                        color: Colors.white.withOpacity(0.85))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _donateCard(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DonationScreen()),
        );
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [goldDark, goldDeep],
          ),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: goldDeep.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.favorite_rounded,
                  color: Colors.white, size: 22.sp),
            ),
            14.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Donate",
                      style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w700)),
                  4.verticalSpace,
                  Text("Support the temple's seva & upkeep",
                      style: GoogleFonts.inter(
                          fontSize: 11.sp,
                          color: Colors.white.withOpacity(0.85))),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                color: Colors.white.withOpacity(0.85), size: 16.sp),
          ],
        ),
      ),
    );
  }

  Widget _liveDarshanCard(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: () => _openLiveDarshan(context),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [maroonDeep, maroon],
          ),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: maroon.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.live_tv_rounded, color: gold, size: 22.sp),
            ),
            14.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text("Live Darshan",
                          style: GoogleFonts.inter(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                      8.horizontalSpace,
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text("LIVE",
                            style: GoogleFonts.inter(
                                fontSize: 9.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5)),
                      ),
                    ],
                  ),
                  4.verticalSpace,
                  Text("Watch the temple darshan live",
                      style: GoogleFonts.inter(
                          fontSize: 11.sp,
                          color: Colors.white.withOpacity(0.75))),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                color: Colors.white.withOpacity(0.85), size: 16.sp),
          ],
        ),
      ),
    );
  }

  Future<void> _openLiveDarshan(BuildContext context) async {
    final uri = Uri.parse(liveDarshanUrl);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open Live Darshan"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> logoutdialog({required BuildContext context}) async {
    await SharedPreferenceHelper.clearWholeData();
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const Samloginscreen()),
          (_) => false);
    }
  }
}
