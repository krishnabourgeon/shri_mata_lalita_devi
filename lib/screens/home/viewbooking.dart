import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:punnyam/common/appbar.dart';

class ViewbookingScreen extends StatelessWidget {
  const ViewbookingScreen({
    super.key,
    this.cusname,
    this.check,
    this.star,
    this.diety,
    this.pooja,
    this.qty,
    this.date,
    this.rate,
  });

  final String? cusname;
  final String? star;
  final String? diety;
  final String? pooja;
  final String? date;
  final String? rate;
  final bool? check;
  final int? qty;

  @override
  Widget build(BuildContext context) {
    final bool isUpcoming = check ?? false;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F3),
      appBar: Customappbar(
        text: "Pooja Details",
        ontap: () => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            /// 🔥 Status Badge
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 10.h,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.r),
                color:
                    isUpcoming ? const Color(0xFF500202) : Colors.grey.shade600,
              ),
              child: Text(
                isUpcoming ? "Upcoming Pooja" : "Previous Pooja",
                style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),

            25.verticalSpace,

            /// 🌿 Main Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              padding: EdgeInsets.all(22.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    pooja ?? "Pooja",
                    style: GoogleFonts.inter(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF3D2B2B),
                    ),
                  ),

                  6.verticalSpace,

                  Text(
                    diety ?? "Deity",
                    style: GoogleFonts.inter(
                      fontSize: 13.sp,
                      color: const Color(0xFF8A7C7C),
                    ),
                  ),

                  20.verticalSpace,

                  const Divider(),

                  20.verticalSpace,

                  /// Details Section
                  _detailTile(Icons.person_outline, "Customer", cusname),
                  _detailTile(Icons.star_border, "Star", star),
                  _detailTile(Icons.confirmation_number_outlined, "Quantity",
                      qty?.toString()),
                  _detailTile(Icons.calendar_today_outlined, "Date", date),

                  25.verticalSpace,

                  /// 💰 Rate Section (Highlight)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: 14.h,
                      horizontal: 16.w,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.r),
                      color: const Color(0xFFF3EAEA),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Amount",
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF3D2B2B),
                          ),
                        ),
                        Text(
                          "₹ ${rate ?? "0"}",
                          style: GoogleFonts.inter(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF500202),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailTile(IconData icon, String label, String? value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Container(
            height: 38.h,
            width: 38.w,
            decoration: BoxDecoration(
              color: const Color(0xFFF3EAEA),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: const Color(0xFF500202),
            ),
          ),
          14.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    color: const Color(0xFF8A7C7C),
                  ),
                ),
                3.verticalSpace,
                Text(
                  value ?? "—",
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3D2B2B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
