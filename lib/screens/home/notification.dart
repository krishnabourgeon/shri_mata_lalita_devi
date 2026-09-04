import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/common/appbar.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Customappbar(
        ontap: () => Navigator.of(context).pop(),
        text: "Notifications",
      ),
      body: Column(
        children: [
          20.verticalSpace,
          ListView.separated(
              itemCount: 3,
              separatorBuilder: (context, index) => 15.verticalSpace,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    Container(
                        decoration: const BoxDecoration(
                            gradient: LinearGradient(colors: [
                              Color.fromRGBO(121, 158, 175, 1),
                              Color.fromRGBO(41, 99, 131, 1)
                            ]),
                            shape: BoxShape.circle),
                        width: 52.w,
                        height: 52.h,
                        child: const Icon(Icons.notifications_none)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Sample notification ",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400, fontSize: 12.sp),
                            ),
                          ],
                        ),
                        Text(
                          "36 min ago",
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w400,
                              fontSize: 13.sp,
                              color: const Color.fromRGBO(150, 150, 150, 1)),
                        )
                      ],
                    ).horizontalPadding(10.w)
                  ],
                ).horizontalPadding(10.w);
              })
        ],
      ).horizontalPadding(20.w),
    );
  }
}
