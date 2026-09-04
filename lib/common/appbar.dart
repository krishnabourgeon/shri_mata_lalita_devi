import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:punnyam/screens/home/home.dart';

class Customappbar extends StatelessWidget implements PreferredSizeWidget {
  final Function()? ontap;
  final String? text;
  const Customappbar({super.key, this.ontap, this.text});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: const Color.fromARGB(255, 80, 2, 2),
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: true,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Color.fromARGB(255, 80, 2, 2),
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      leadingWidth: 60.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 10.w),
        child: Center(
          child: InkWell(
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            onTap: ontap,
            child: Image.asset(
              "assets/Group.png",
              color: Colors.white,
              height: 25.h,
              width: 25.w,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      title: Text(
        text ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontWeight: FontWeight.w600, fontSize: 21.sp, color: Colors.white),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 15.w),
          child: InkWell(
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            onTap: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (buildContext) => const Home()),
                (route) => false),
            child: Icon(
              Icons.home,
              color: Colors.white,
              size: 30.sp,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60.h);
}
