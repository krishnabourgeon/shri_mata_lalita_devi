import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/common/appbar.dart';
import 'package:punnyam/common/color_palette.dart';
import 'package:punnyam/common/common_button.dart';
import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/widgets/common_textfiled.dart';
import 'package:punnyam/widgets/punnyam_textfiled.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  TextEditingController name = TextEditingController();
  TextEditingController phn = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController house = TextEditingController();
  TextEditingController post = TextEditingController();
  TextEditingController street = TextEditingController();
  TextEditingController district = TextEditingController();
  TextEditingController state = TextEditingController();
  TextEditingController pincode = TextEditingController();
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);

  @override
  void initState() {
    final home = context.read<HomeProvider>();
    name = TextEditingController(text: home.profile?.data?.name ?? 'Customer');
    phn = TextEditingController(text: home.profile?.data?.mobile ?? '');
    email = TextEditingController(text: home.profile?.data?.email ?? '');
    house = TextEditingController(text: home.profile?.data?.house ?? '');
    street = TextEditingController(text: home.profile?.data?.street ?? '');
    post = TextEditingController(text: home.profile?.data?.post ?? '');
    pincode = TextEditingController(text: home.profile?.data?.pincode ?? '');
    district = TextEditingController(text: home.profile?.data?.district ?? '');
    state = TextEditingController(text: home.profile?.data?.state ?? '');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Customappbar(
        text: "Edit Profile",
        ontap: () => Navigator.of(context).pop(),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Consumer<HomeProvider>(
            builder: (context, homeprovider, child) => Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    // SizedBox(
                    //     width: 110.w,
                    //     height: 110.h,
                    //     child: Image.asset("assets/Maskgroup1.png")),

                    Icon(
                      Icons.account_circle,
                      size: 120.w,
                      color: HexColor("7776B3"),
                    ),
                    Text(
                      homeprovider.profile?.data?.name ?? 'Customer',
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 20.sp,
                          color: const Color.fromRGBO(0, 0, 0, 1)),
                    ),
                    30.verticalSpace,
                    Container(
                        width: 336.w,
                        height: 43.h,
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(239, 239, 239, 1),
                            borderRadius: BorderRadius.circular(7.r)),
                        child: PunnyamTextFields2(
                          fill: true,
                          paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                          textEditingController: name,
                          hintText: "Name",
                        )),
                    10.verticalSpace,
                    Container(
                        width: 336.w,
                        height: 43.h,
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(239, 239, 239, 1),
                            borderRadius: BorderRadius.circular(7.r)),
                        child: PunnyamTextField(
                          fill: true,
                          textEditingController: phn,
                          hintText: "Phone Number",
                          keyboardType: TextInputType.number,
                        )),
                    10.verticalSpace,
                    Container(
                        width: 336.w,
                        height: 43.h,
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(239, 239, 239, 1),
                            borderRadius: BorderRadius.circular(7.r)),
                        child: PunnyamTextFields2(
                          fill: true,
                          paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                          textEditingController: email,
                          hintText: "Email Address",
                        )),
                    10.verticalSpace,
                    Container(
                        width: 336.w,
                        height: 43.h,
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(239, 239, 239, 1),
                            borderRadius: BorderRadius.circular(7.r)),
                        child: PunnyamTextFields2(
                          paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                          fill: true,
                          hintText: "House",
                          textEditingController: house,
                        )),
                    10.verticalSpace,
                    Container(
                        width: 336.w,
                        height: 43.h,
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(239, 239, 239, 1),
                            borderRadius: BorderRadius.circular(7.r)),
                        child: PunnyamTextFields2(
                          fill: true,
                          paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                          textEditingController: street,
                          hintText: "Street",
                        )),
                    10.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                              width: 336.w,
                              height: 43.h,
                              decoration: BoxDecoration(
                                  color: const Color.fromRGBO(239, 239, 239, 1),
                                  borderRadius: BorderRadius.circular(7.r)),
                              child: PunnyamTextFields2(
                                fill: true,
                                paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                                textEditingController: post,
                                hintText: "Post",
                              )),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: Container(
                              width: 336.w,
                              height: 43.h,
                              decoration: BoxDecoration(
                                  color: const Color.fromRGBO(239, 239, 239, 1),
                                  borderRadius: BorderRadius.circular(7.r)),
                              child: PunnyamTextFields2(
                                fill: true,
                                paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                                textEditingController: pincode,
                                hintText: "Pincode",
                              )),
                        ),
                      ],
                    ),
                    10.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                              width: 336.w,
                              height: 43.h,
                              decoration: BoxDecoration(
                                  color: const Color.fromRGBO(239, 239, 239, 1),
                                  borderRadius: BorderRadius.circular(7.r)),
                              child: PunnyamTextFields2(
                                fill: true,
                                paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                                textEditingController: district,
                                hintText: "District",
                              )),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: Container(
                              width: 336.w,
                              height: 43.h,
                              decoration: BoxDecoration(
                                  color: const Color.fromRGBO(239, 239, 239, 1),
                                  borderRadius: BorderRadius.circular(7.r)),
                              child: PunnyamTextFields2(
                                fill: true,
                                paddings: EdgeInsets.only(left: 20.w, top: 5.h),
                                textEditingController: state,
                                hintText: "State",
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: isLoading,
                  builder: (context, value, child) => InkWell(
                      onTap: () async {
                        isLoading.value = true;
                        await homeprovider
                            .updateprofile(
                                district: district.text,
                                email: email.text,
                                name: name.text,
                                pincode: pincode.text,
                                post: post.text,
                                state: state.text,
                                street: street.text,
                                house: house.text)
                            .catchError((error) {
                          isLoading.value = false;
                        });
                        if (homeprovider.profile?.status == true) {
                          Helpers.successToast("Profile Updated Succesfully");
                          if (!context.mounted) return;
                          Navigator.of(context).pop(false);
                        } else {
                          Helpers.successToast("Field is Empty");
                        }
                        isLoading.value = false;
                      },
                      child: CommonButton(
                        title: "Save Changes",
                        isLoading: isLoading.value,
                      )),
                ),
                10.verticalSpace,
              ],
            ).horizontalPadding(20.w).verticalPadding(15.h),
          ),
        ),
      ),
    );
  }
}
