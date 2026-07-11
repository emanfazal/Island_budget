import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class CustomSwitch extends StatefulWidget {
  final bool? value; // optional
  final ValueChanged<bool>? onChanged; // optional

  const CustomSwitch({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  late bool _internalValue;

  @override
  void initState() {
    super.initState();
    _internalValue = widget.value ?? true; // fallback to true
  }

  void _toggleSwitch() {
    final newValue = !(widget.value ?? _internalValue);

    if (widget.onChanged != null) {
      widget.onChanged!(newValue);
    } else {
      // Manage internal state only if no external onChanged
      setState(() {
        _internalValue = newValue;
      });
    }
  }

  @override
  void didUpdateWidget(covariant CustomSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != oldWidget.value) {
      _internalValue = widget.value!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final isActive = widget.value ?? _internalValue;

    return GestureDetector(
      onTap: _toggleSwitch,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 45.w,
        height: 25.h,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: isActive ? theme.primary : theme.alternate,
        ),
        child: Align(
          alignment: isActive ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22.r,
            height: 22.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.primaryBackground,
            ),
          ),
        ),
      ),
    );
  }
}
