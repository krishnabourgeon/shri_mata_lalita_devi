import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/common/appbar.dart';
import 'package:punnyam/common/color_palette.dart';
import 'package:punnyam/common/common_functions.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/samlogin.dart';
import 'package:punnyam/screens/home/editprofile.dart';
import 'package:punnyam/screens/home/mytranscation.dart';
import 'package:punnyam/screens/home/notification.dart';

import 'package:punnyam/services/shared_preference_helper.dart';

class Myprofile extends StatefulWidget {
  const Myprofile({super.key});

  @override
  State<Myprofile> createState() => _MyprofileState();
}

class _MyprofileState extends State<Myprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Customappbar(
        text: "My Profile",
        ontap: () => Navigator.of(context).pop(),
      ),
      body: Consumer<HomeProvider>(
        builder: (context, homeprovider, child) => Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(children: [
              30.verticalSpace,
              Icon(
                Icons.account_circle,
                size: 120.w,
                color: HexColor("7776B3"),
              ),
              // Image.asset("assets/Maskgroup1.png")),
              Text(
                homeprovider.profile?.data?.name ?? 'Customer',
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                    color: const Color.fromRGBO(0, 0, 0, 1)),
              ),
              30.verticalSpace,
              InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const Editprofile(),
                )),
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(243, 243, 243, 1),
                      borderRadius: BorderRadius.circular(5.r)),
                  width: 348.w,
                  height: 48.h,
                  child: Row(
                    children: [
                      Text(
                        "Edit profile",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            color: const Color.fromRGBO(39, 36, 36, 1)),
                      )
                    ],
                  ).leftPadding(40.w).verticalPadding(11.h),
                ),
              ),
              15.verticalSpace,
              InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const Mytransactions(),
                )),
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(243, 243, 243, 1),
                      borderRadius: BorderRadius.circular(5.r)),
                  width: 348.w,
                  height: 48.h,
                  child: Row(
                    children: [
                      Text(
                        "My Transactions",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            color: const Color.fromRGBO(39, 36, 36, 1)),
                      )
                    ],
                  ).leftPadding(40.w).verticalPadding(11.h),
                ),
              ),
              15.verticalSpace,
              InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const Notifications(),
                )),
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(243, 243, 243, 1),
                      borderRadius: BorderRadius.circular(5.r)),
                  width: 348.w,
                  height: 48.h,
                  child: Row(
                    children: [
                      Text(
                        "Notifications",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                            color: const Color.fromRGBO(39, 36, 36, 1)),
                      )
                    ],
                  ).leftPadding(40.w).verticalPadding(11.h),
                ),
              ),
            ]),
            InkWell(
              onTap: () async {
                final model = context.read<BillingProvider>();
                // final prefs = await SharedPreferences.getInstance();
                // prefs.clear();
                await SharedPreferenceHelper.clearWholeData();
                await model.logoutclear();

                CommonFunctions.afterInit(() => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Samloginscreen()),
                    (route) => false));
                // Navigator.of(context).pushAndRemoveUntil(
                //     MaterialPageRoute(
                //       builder: (context) => const Login(),
                //     ),
                //     (Route<dynamic> route) => false);
              },
              child: Text(
                "Log Out",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 15.sp,
                    color: const Color.fromRGBO(255, 0, 0, 1)),
              ),
            ).bottomPadding(40.h),
          ],
        ).horizontalPadding(20.w),
      ),
    );
  }
}
