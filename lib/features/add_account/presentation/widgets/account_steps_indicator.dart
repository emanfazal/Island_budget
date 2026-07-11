import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class AccountStepsIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const AccountStepsIndicator({
    required this.currentStep,
    required this.totalSteps,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalSteps, (index) {
          final stepNum = index + 1;
          final isActive = stepNum == currentStep;
          final isCompleted = stepNum < currentStep;

          return Row(
            children: [
              Container(
                width: isActive ? 32.r : 24.r,
                height: isActive ? 32.r : 24.r,
                decoration: BoxDecoration(
                  color:
                      isCompleted || isActive ? theme.primary : theme.alternate,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$stepNum',
                    style: TextStyle(
                      color: isCompleted || isActive
                          ? Colors.white
                          : theme.secondaryText,
                      fontSize: isActive ? 14.sp : 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              if (index < totalSteps - 1)
                Container(
                  width: 40.w,
                  height: 2.h,
                  color:
                      stepNum < currentStep ? theme.primary : theme.alternate,
                ),
            ],
          );
        }),
      ),
    );
  }
}
