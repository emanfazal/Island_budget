import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class AppRadio extends StatelessWidget {
  final bool isSelected;
  final void Function() onSelect;
  const AppRadio({required this.isSelected, required this.onSelect, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Container(
        width: 18.r,
        height: 18.r,
        decoration: BoxDecoration(
          color: theme.transparent,
          border: Border.all(
            color: theme.primary,
            width: 2.r,
          ),
          shape: BoxShape.circle,
        ),
        child: Container(
            margin: EdgeInsets.all(2.r),
            decoration: BoxDecoration(
              color: isSelected ? theme.primary : theme.transparent,
              shape: BoxShape.circle,
            )));
  }
}
