import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PunnyamTextFields2 extends StatefulWidget {
  final String hintText;
  final IconData? prefixIcon;
  final bool makePasswordField;
  final TextEditingController? textEditingController;
  final Function(String value)? onChanged;
  final TextInputAction? textInputAction;
  final TextStyle? hintStyle;
  final TextInputType? keyboardType;
  final EdgeInsetsGeometry? paddings;
  final List<TextInputFormatter>? inputFormatter;
  final bool? isEnabled;
  final int? maxLength;
  final double? height;
  final double? width;
  final bool? fill;
  const PunnyamTextFields2(
      {super.key,
      this.hintText = "",
      this.prefixIcon,
      this.fill = false,
      this.makePasswordField = false,
      this.paddings,
      this.textEditingController,
      this.onChanged,
      this.textInputAction,
      this.hintStyle,
      this.keyboardType,
      this.inputFormatter,
      this.isEnabled,
      this.maxLength,
      this.height,
      this.width,
      required});

  @override
  State<PunnyamTextFields2> createState() => _PunnyamTextFields2State();
}

class _PunnyamTextFields2State extends State<PunnyamTextFields2> {
  bool enableObscure = true;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      width: widget.width ?? MediaQuery.of(context).size.width,
      padding: widget.paddings ?? EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
          border: widget.fill == false ? Border.all(color: Colors.black) : null,
          color: widget.fill == false ? null : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(7.r)),
      child: TextFormField(
          style: const TextStyle(color: Colors.black),
          textAlignVertical: TextAlignVertical.top,
          maxLength: widget.maxLength,
          enabled: widget.isEnabled ?? true,
          inputFormatters: widget.inputFormatter,
          controller: widget.textEditingController,
          obscureText: widget.makePasswordField ? enableObscure : false,
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction ?? TextInputAction.next,
          keyboardType: widget.keyboardType ?? TextInputType.name,
          decoration: InputDecoration(
              contentPadding: EdgeInsets.zero,
              counterText: '',
              focusColor: Colors.black,
              // filled: true,
              // fillColor: Colors.red,
              hintText: widget.hintText,
              hintStyle: widget.hintStyle ??
                  TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
              border: InputBorder.none,

              // contentPadding:
              //     EdgeInsets.symmetric(vertical: 0.h, horizontal: 10.w),
              prefixIcon: widget.prefixIcon != null
                  ? Icon(
                      widget.prefixIcon,
                      color: Colors.grey.shade600,
                    )
                  : null,
              suffixIcon: Column(
                children: [
                  const Icon(Icons.edit),
                  //Image.asset("assets/edit.png"),
                  Image.asset("assets/Vector8.png")
                ],
              ))),
    );
  }
}
