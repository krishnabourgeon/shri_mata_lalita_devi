// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import 'package:punnyam/providers/billing_provider.dart';
// import 'package:punnyam/providers/home_provider.dart';
// import 'package:punnyam/samlogin.dart';
// import 'package:punnyam/services/network/app_config.dart';
// import 'package:punnyam/services/shared_preference_helper.dart';

// import '../home/home.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     checkLogged();
//     super.initState();
//   }

//   checkLogged() async {
//     await SharedPreferenceHelper.getToken();
//     // await SharedPreferenceHelper.getsettings();
//     Future.delayed(const Duration(seconds: 2), () => navToScreen());
//   }

//   navToScreen() async {
//     final home = context.read<HomeProvider>();
//     final bill = context.read<BillingProvider>();

//     if ((AppConfig.accessToken ?? '').isNotEmpty) {
//       await home.getprofile();
//       // await home.getquickbill();
//       if (!mounted) return;
//       bill.getPaymentModes(context);
//       await bill.getactivebookings(context);
//       if (!mounted) return;
//       await bill.getprevbookings(context);
//       bill.getStars();
//       if (!mounted) return;
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => const Home()),
//           (route) => false);
//     } else {
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => const Samloginscreen()),
//           (route) => false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF800000),
//       appBar: AppBar(
//           toolbarHeight: 0,
//           elevation: 0,
//           systemOverlayStyle: const SystemUiOverlayStyle(
//             statusBarColor: Colors.white,
//             statusBarIconBrightness: Brightness.dark,
//             statusBarBrightness: Brightness.light,
//           )),
//       body: SizedBox(
//         height: double.maxFinite,
//         width: double.maxFinite,
//         // decoration: BoxDecoration(
//         //     gradient: LinearGradient(
//         //         begin: Alignment.centerLeft,
//         //         end: Alignment.centerRight,
//         //         colors: [
//         //       ColorPalette.orange,
//         //       ColorPalette.primaryColor,
//         //     ])),
//         child: Center(
//             child: Image.asset(
//           'assets/punyamimage.png',
//           width: 300.w,
//           height: 200.w,
//           fit: BoxFit.contain,
//         )),
//       ),
//     );
//   }
// }
