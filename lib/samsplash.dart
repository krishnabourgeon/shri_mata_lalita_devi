import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/samwelcome.dart';
import 'package:punnyam/screens/home/home.dart';
import 'package:punnyam/services/network/app_config.dart';
import 'package:punnyam/services/shared_preference_helper.dart';
import 'package:shimmer/shimmer.dart';

class Samsplashscreen extends StatefulWidget {
  const Samsplashscreen({super.key});

  @override
  State<Samsplashscreen> createState() => _SamsplashscreenState();
}

class _SamsplashscreenState extends State<Samsplashscreen> {
  @override
  void initState() {
    checkLogged();
    super.initState();
  }

  checkLogged() async {
    await SharedPreferenceHelper.getToken();

    Future.delayed(const Duration(seconds: 2), () => navToScreen());
  }

  navToScreen() async {
    final home = context.read<HomeProvider>();
    final bill = context.read<BillingProvider>();
    try {
      await home.getversion();
      if ((AppConfig.accessToken ?? '').isNotEmpty) {
        await SharedPreferenceHelper.getid();
        await SharedPreferenceHelper.getname();
        await home.getprofile();
        if (!mounted) return;
        bill.getPaymentModes(context);
        await bill.getactivebookings(context);
        if (!mounted) return;
        await bill.getprevbookings(context);
        bill.getStars();
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const Home()),
            (route) => false);
      } else {
        Navigator.pushAndRemoveUntil(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => const Samwelcomescreen()),
            (route) => false);
      }
    } catch (e) {
      debugPrint("Error during splash screen initialization: $e");
      // Proceed to welcome screen as a fallback
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Samwelcomescreen()),
          (route) => false);
    }
  }

  // Direction A — "Warm Devotional" palette (matches the redesigned
  // login/home screens): the app's existing maroon/gold, refined.
  static const _maroon = Color(0xFF7A1414);
  static const _maroonDark = Color(0xFF500202);
  static const _gold = Color(0xFFB57A2C);
  static const _goldLight = Color(0xFFE8C87A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          toolbarHeight: 0,
          elevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: _maroonDark,
            // Light icons so they're visible against the dark maroon
            // background (the previous Brightness.dark made them
            // effectively invisible on device).
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          )),
      backgroundColor: _maroonDark,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_maroon, _maroonDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),
              Container(
                width: 168.w,
                height: 168.w,
                padding: EdgeInsets.all(5.w),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [_goldLight, _gold],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assets/lalita-devi-logo.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              Text(
                "Welcome to",
                style: GoogleFonts.inter(
                  color: _goldLight,
                  fontSize: 14.sp,
                  letterSpacing: 0.4,
                ),
              ),
              SizedBox(height: 6.h),
              Shimmer.fromColors(
                baseColor: const Color.fromARGB(255, 133, 49, 49),
                highlightColor: const Color.fromARGB(255, 245, 205, 118),
                period: const Duration(seconds: 3),
                child: Text(
                  "MAA LALITA DEVI MANDIR",
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 4.h),
              // Text(
              //   "TEMPLE NAIMISHARANYA",
              //   style: GoogleFonts.inter(
              //     color: Colors.white.withValues(alpha: 0.85),
              //     fontSize: 15.sp,
              //     fontWeight: FontWeight.w600,
              //     letterSpacing: 0.5,
              //   ),
              // ),
              const Spacer(flex: 3),
              SizedBox(
                width: 22.w,
                height: 22.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(_goldLight),
                ),
              ),
              SizedBox(height: 48.h),
            ],
          ),
        ),
      ),
    );
  }
}
