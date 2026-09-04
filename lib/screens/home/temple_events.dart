// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:punnyam/common/Helper/extension.dart';
// import 'package:punnyam/common/appbar.dart';

// class Templeevents extends StatefulWidget {
//   const Templeevents({super.key});

//   @override
//   State<Templeevents> createState() => _TempleeventsState();
// }

// class _TempleeventsState extends State<Templeevents> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: Customappbar(
//         text: "Events",
//         ontap: () => Navigator.of(context).pop(),
//       ),
//       body: Column(
//         children: [
//           30.verticalSpace,
//           Container(
//             decoration: BoxDecoration(
//                 border:
//                     Border.all(color: const Color.fromRGBO(137, 137, 137, 1)),
//                 borderRadius: BorderRadius.circular(14.r)),
//             width: 339.w,
//             height: 245.h,
//             child: Column(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(14.r),
//                       image: const DecorationImage(
//                           image: AssetImage("assets/ThrissurPooram.png"),
//                           fit: BoxFit.cover)),
//                   width: 338.w,
//                   height: 127.h,
//                   // child: Image.asset("assets/ThrissurPooram.png")
//                 ),
//                 15.verticalSpace,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "SREE MAHADEVAMANGALAM TEMPLE",
//                       style: GoogleFonts.inter(
//                           fontWeight: FontWeight.w700,
//                           fontSize: 15.sp,
//                           color: const Color.fromRGBO(10, 10, 10, 1)),
//                     ),
//                   ],
//                 ),
//                 5.verticalSpace,
//                 Row(
//                   children: [
//                     Text(
//                       "Event Name",
//                       style: GoogleFonts.inter(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 15.sp,
//                           color: const Color.fromRGBO(10, 10, 10, 1)),
//                     ),
//                   ],
//                 ).leftPadding(15.w),
//                 3.verticalSpace,
//                 Row(
//                   children: [
//                     Text(
//                       "12 Oct 2023 - 10 AM TO 3 PM",
//                       style: GoogleFonts.inter(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 12.sp,
//                           color: const Color.fromRGBO(95, 95, 95, 1)),
//                     ),
//                   ],
//                 ).leftPadding(15.w)
//               ],
//             ),
//           )
//         ],
//       ).horizontalPadding(20.w),
//     );
//   }
// }
