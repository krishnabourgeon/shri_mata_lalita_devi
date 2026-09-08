import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:punnyam/common/appbar.dart';

/// Maroon & rose-gold/copper palette shared with the "My Bookings" list
/// screen — kept as a local copy since both files define it privately.
class _Palette {
  static const maroonDark = Color(0xFF3D0C0C);
  static const maroon = Color(0xFF6B1414);
  static const maroonLight = Color(0xFF8C2A2A);
  static const roseGold = Color(0xFFB8754F);
  static const roseGoldLight = Color(0xFFE8B79A);
  static const cream = Color(0xFFFFF8EF);
  static const textMuted = Color(0xFF7A5C5C);
}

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
      backgroundColor: _Palette.cream,
      appBar: Customappbar(
        text: "Pooja Details",
        ontap: () => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
        child: Column(
          children: [
            _StatusBadge(isUpcoming: isUpcoming),
            22.verticalSpace,
            _TicketCard(
              pooja: pooja,
              diety: diety,
              cusname: cusname,
              star: star,
              qty: qty,
              date: date,
              rate: rate,
              isUpcoming: isUpcoming,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isUpcoming;
  const _StatusBadge({required this.isUpcoming});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        gradient: LinearGradient(
          colors: isUpcoming
              ? [_Palette.roseGold, _Palette.roseGoldLight]
              : [_Palette.maroon, _Palette.maroonLight],
        ),
        boxShadow: [
          BoxShadow(
            color: (isUpcoming ? _Palette.roseGold : _Palette.maroon)
                .withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUpcoming ? Icons.event_available_rounded : Icons.history_rounded,
            size: 15.sp,
            color: isUpcoming ? _Palette.maroonDark : Colors.white,
          ),
          6.horizontalSpace,
          Text(
            isUpcoming ? "Upcoming Pooja" : "Previous Pooja",
            style: GoogleFonts.inter(
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w700,
              color: isUpcoming ? _Palette.maroonDark : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// A "ticket stub" style card — a frosted header with the pooja/deity name,
/// a dashed perforation, then the detail rows and the amount highlight.
class _TicketCard extends StatelessWidget {
  final String? pooja;
  final String? diety;
  final String? cusname;
  final String? star;
  final int? qty;
  final String? date;
  final String? rate;
  final bool isUpcoming;

  const _TicketCard({
    required this.pooja,
    required this.diety,
    required this.cusname,
    required this.star,
    required this.qty,
    required this.date,
    required this.rate,
    required this.isUpcoming,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            color: Colors.white.withOpacity(0.75),
            border: Border.all(color: _Palette.roseGold.withOpacity(0.35)),
            boxShadow: [
              BoxShadow(
                color: _Palette.maroonDark.withOpacity(0.10),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(22.w, 24.w, 22.w, 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 46.w,
                          height: 46.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [_Palette.roseGold, _Palette.roseGoldLight],
                            ),
                          ),
                          child: Icon(
                            Icons.self_improvement_rounded,
                            color: _Palette.maroonDark,
                            size: 24.sp,
                          ),
                        ),
                        14.horizontalSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pooja ?? "Pooja",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: _Palette.maroonDark,
                                ),
                              ),
                              4.verticalSpace,
                              Text(
                                diety ?? "Deity",
                                style: GoogleFonts.inter(
                                  fontSize: 12.5.sp,
                                  color: _Palette.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _Perforation(),
              Padding(
                padding: EdgeInsets.fromLTRB(22.w, 20.h, 22.w, 22.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DetailTile(
                      icon: Icons.person_outline_rounded,
                      label: "Customer",
                      value: cusname,
                    ),
                    _DetailTile(
                      icon: Icons.star_border_rounded,
                      label: "Star",
                      value: star,
                    ),
                    _DetailTile(
                      icon: Icons.confirmation_number_outlined,
                      label: "Quantity",
                      value: qty?.toString(),
                    ),
                    _DetailTile(
                      icon: Icons.calendar_today_outlined,
                      label: "Date",
                      value: date,
                      isLast: true,
                    ),
                    20.verticalSpace,
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 18.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            _Palette.maroonDark,
                            _Palette.maroon,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _Palette.maroon.withOpacity(0.35),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Amount",
                            style: GoogleFonts.inter(
                              fontSize: 13.5.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white.withOpacity(0.85),
                            ),
                          ),
                          Text(
                            "₹ ${rate ?? "0"}",
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 19.sp,
                              fontWeight: FontWeight.w700,
                              color: _Palette.roseGoldLight,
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
      ),
    );
  }
}

/// Dashed horizontal line evoking a ticket-stub perforation, with a small
/// notch cut into each side of the card.
class _Perforation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Positioned(
            left: -12.w,
            child: Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: _Palette.cream,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: -12.w,
            child: Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: _Palette.cream,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: CustomPaint(
              size: Size(double.infinity, 1),
              painter: _DashedLinePainter(color: _Palette.roseGold.withOpacity(0.5)),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2;
    const dashWidth = 5.0;
    const dashSpace = 4.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashWidth, 0), paint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final bool isLast;

  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 16.h),
      child: Row(
        children: [
          Container(
            height: 38.h,
            width: 38.w,
            decoration: BoxDecoration(
              color: _Palette.roseGold.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: _Palette.maroon,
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
                    color: _Palette.textMuted,
                  ),
                ),
                3.verticalSpace,
                Text(
                  value ?? "—",
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: _Palette.maroonDark,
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
