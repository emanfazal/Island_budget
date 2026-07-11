import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class AppCheckBox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged; // ✅ Correct type

  const AppCheckBox({
    required this.value,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return InkWell(
      onTap: () => onChanged(!value), // toggles value
      child: Container(
        height: 16.r,
        width: 16.r,
        decoration: BoxDecoration(
          color: value ? theme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(5.r),
          border: Border.all(
            color: value ? Colors.transparent : theme.secondaryText,
            width: 0.5.h,
          ),
        ),
        child: value
            ? Icon(
                Icons.check,
                size: 14.r,
                color: Colors.black, // optional, better visibility
              )
            : const SizedBox(),
      ),
    );
  }
}
