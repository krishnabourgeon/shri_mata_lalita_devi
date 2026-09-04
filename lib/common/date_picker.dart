import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:punnyam/common/color_palette.dart';

class PunnyamDatePicker extends StatefulWidget {
  final String? title;
  final void Function(String date)? onChanged;
  final bool? isFromDate;
  final bool? isFirstDate;
  final bool? fill;
  final bool? isEndDate;
  const PunnyamDatePicker(
      {super.key,
      this.onChanged,
      this.fill = false,
      this.title,
      this.isFromDate,
      this.isFirstDate,
      this.isEndDate});

  @override
  State<PunnyamDatePicker> createState() => _PunnyamDatePickerState();
}

class _PunnyamDatePickerState extends State<PunnyamDatePicker> {
  String? pickedDate;
  final DateFormat formatter = DateFormat('y-MM-dd');
  DateTime selectedDate = DateTime.now().add(const Duration(days: 2));

  _selectDate(BuildContext context) async {
    final DateTime? selected = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime.now().add(const Duration(days: 2)),
        // (widget.isFirstDate ?? false)
        //     ? DateTime(1900)
        //     : DateTime.now().subtract(const Duration(days: 0)),
        lastDate: (widget.isEndDate ?? false) ? DateTime.now() : DateTime(2100),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: ColorPalette.orange,
              ),
            ),
            child: child!,
          );
        });
    if (selected != null) {
      selectedDate = selected;
      pickedDate = formatter.format(selectedDate);
      if (widget.onChanged != null) {
        widget.onChanged!(pickedDate!);
      }
      setState(() {});
      debugPrint('$selected');
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await _selectDate(context);
      },
      child: Container(
        width: double.maxFinite,
        height: 50.h,
        decoration: BoxDecoration(
            border: Border.all(
                color: widget.fill == true ? Colors.white : Colors.grey),
            color: widget.fill == false ? Colors.white : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(30.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                widget.title == null
                    ? (widget.isFromDate ?? true)
                        ? 'From Date'
                        : 'Date'
                    : widget.title!,
                //  (pickedDate ?? widget.title ?? ""),
                style: TextStyle(
                    color: widget.title != null
                        ? Colors.black
                        : Colors.grey.shade600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
