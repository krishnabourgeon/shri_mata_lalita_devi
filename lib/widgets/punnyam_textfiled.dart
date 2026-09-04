import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PunnyamTextField extends StatefulWidget {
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
  final int? maxLines;
  const PunnyamTextField(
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
      this.maxLines = 1,
      required});

  @override
  State<PunnyamTextField> createState() => _PunnyamTextFieldState();
}

class _PunnyamTextFieldState extends State<PunnyamTextField> {
  bool enableObscure = true;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.maxLines! > 1 ? null : widget.height ?? 50.h,
      width: widget.width ?? MediaQuery.of(context).size.width,
      padding: widget.paddings ??
          EdgeInsets.symmetric(
              horizontal: 20.w, vertical: widget.maxLines! > 1 ? 10.h : 0),
      decoration: BoxDecoration(
          border: widget.fill == false ? Border.all(color: Colors.black) : null,
          color: widget.fill == false ? null : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(30.r)),
      child: TextFormField(
          style: const TextStyle(color: Colors.black),
          textAlignVertical: TextAlignVertical.top,
          maxLength: widget.maxLength,
          maxLines: widget.maxLines,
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
              suffixIcon: widget.makePasswordField
                  ? Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: IconButton(
                        highlightColor: Colors.white,
                        splashColor: Colors.white,
                        icon: Icon(
                          enableObscure
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20.r,
                          color: enableObscure
                              ? Colors.grey.shade700
                              : Colors.grey.shade700,
                        ),
                        onPressed: () => setState(() {
                          enableObscure = !enableObscure;
                        }),
                      ),
                    )
                  : null)),
    );
  }
}
