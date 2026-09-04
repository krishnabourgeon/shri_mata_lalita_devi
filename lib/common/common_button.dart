import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:punnyam/common/color_palette.dart';

class CommonButton extends StatelessWidget {
  final Widget? child;
  final String? title;
  final Gradient? gradient;
  final double? width;
  final double? height;
  final Color? colors;
  final Function()? onPressed;
  final bool? isLoading;
  final EdgeInsetsGeometry? margin;
  const CommonButton(
      {Key? key,
      this.child,
      this.gradient,
      this.width = double.infinity,
      this.height = 50.0,
      this.onPressed,
      this.title,
      this.colors,
      this.isLoading = false,
      this.margin})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height ?? 50.h,
      margin: margin ?? EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        gradient: gradient ??
            const LinearGradient(colors: [
              Color.fromARGB(255, 87, 61, 5),
              Color.fromARGB(255, 172, 144, 84),
              Color.fromARGB(255, 87, 61, 5)
            ]),
        borderRadius: BorderRadius.circular(30.r),
        color: colors ?? const Color.fromRGBO(255, 229, 0, 1),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.grey.shade500,
        //     offset: const Offset(0.0, 1.5),
        //     blurRadius: 1.5,
        //   ),
        // ]
      ),
      child: (isLoading ?? false)
          ? Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 5.h),
                child: const CircularProgressIndicator(
                  color: Colors.white,
                ),
              ),
            )
          : Material(
              color: Colors.transparent,
              child: InkWell(
                  highlightColor: ColorPalette.orange,
                  splashColor: Colors.white,
                  hoverColor: Colors.white,
                  borderRadius: BorderRadius.circular(30.r),
                  onTap: (isLoading ?? false) ? null : onPressed,
                  child: Center(
                    child: child ??
                        Text(
                          title ?? "Button",
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                            color: const Color.fromRGBO(0, 0, 0, 1),
                          ),
                        ),
                  )),
            ),
    );
  }
}
