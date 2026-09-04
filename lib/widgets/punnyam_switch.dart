import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';

class PunnyamSwitch extends StatefulWidget {
  const PunnyamSwitch({super.key, required this.isOn, required this.onTap});
  final bool isOn;
  final Function(bool value) onTap;
  @override
  State<PunnyamSwitch> createState() => _PunnyamSwitchState();
}

class _PunnyamSwitchState extends State<PunnyamSwitch> {
  @override
  Widget build(BuildContext context) {
    return FlutterSwitch(
      borderRadius: 14.r,
      padding: 7,
      inactiveColor: const Color.fromRGBO(243, 227, 218, 1),
      inactiveToggleColor: const Color.fromRGBO(101, 101, 101, 1),
      activeColor: const Color.fromRGBO(255, 217, 194, 1),
      activeToggleColor: const Color.fromRGBO(253, 95, 0, 1),

      // This bool value toggles the switch.
      value: widget.isOn,

      // activeColor: ColorPalette.orange,
      onToggle: widget.onTap,
    );
  }
}
