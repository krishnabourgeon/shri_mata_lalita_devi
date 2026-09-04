import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/common/appbar.dart';

class Mytransactions extends StatefulWidget {
  const Mytransactions({super.key});

  @override
  State<Mytransactions> createState() => _MytransactionsState();
}

class _MytransactionsState extends State<Mytransactions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Customappbar(
        text: "My Transactions",
        ontap: () => Navigator.of(context).pop(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            20.verticalSpace,
            ListView.separated(
              itemCount: 5,
              separatorBuilder: (context, index) => 10.verticalSpace,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    Container(
                      width: 54.w,
                      height: 55.h,
                      decoration: BoxDecoration(
                          color: const Color.fromRGBO(243, 243, 243, 1),
                          borderRadius: BorderRadius.circular(5.r)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "14",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                fontSize: 20.sp,
                                color: const Color.fromRGBO(0, 0, 0, 1)),
                          ),
                          Text("April",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 9.sp,
                                  color:
                                      const Color.fromRGBO(111, 105, 105, 1)))
                        ],
                      ),
                    ),
                    5.horizontalSpace,
                    Container(
                      width: 250.w,
                      height: 55.h,
                      decoration: BoxDecoration(
                          color: const Color.fromRGBO(243, 243, 243, 1),
                          borderRadius: BorderRadius.circular(5.r)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Row(
                                children: [
                                  Text("Pushpanjali Booking",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.sp,
                                          color: const Color.fromRGBO(
                                              0, 0, 0, 1))),
                                ],
                              ),
                              Row(
                                children: [
                                  Text("Mode of payment",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 10.sp,
                                          color: const Color.fromRGBO(
                                              114, 107, 107, 1))),
                                  5.horizontalSpace,
                                  const Text("UPI")
                                  // Image.asset("assets/UPI_logo.png")
                                ],
                              ).rightPadding(25.w)
                            ],
                          ).horizontalPadding(20.w).topPadding(10.h),
                          // 10.horizontalSpace,
                          Text("-300",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.sp,
                                  color: const Color.fromRGBO(0, 0, 0, 1)))
                        ],
                      ).rightPadding(10.w),
                    )
                  ],
                );
              },
            ),
          ],
        ).horizontalPadding(20.w),
      ),
    );
  }
}
