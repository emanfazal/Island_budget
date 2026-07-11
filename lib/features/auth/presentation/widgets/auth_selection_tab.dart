import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/auth/presentation/providers/auth_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class AuthSelectionTab extends StatelessWidget {
  const AuthSelectionTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Consumer<AuthProvider>(
      builder: (context, provider, child) => Container(
        width: 1.sw,
        height: 46.h,
        decoration: BoxDecoration(
          color: theme.primaryBackground,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.r),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    provider.changeTab(AuthTabEnum.signin);
                  },
                  child: Container(
                    height: 1.sh,
                    decoration: BoxDecoration(
                      color: provider.isSelectedTab(AuthTabEnum.signin)
                          ? theme.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: AppText(
                        text: AppLocalizations.of(context)!.signIn,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: theme.primaryText,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    provider.changeTab(AuthTabEnum.signup);
                  },
                  child: Container(
                    height: 1.sh,
                    decoration: BoxDecoration(
                      color: provider.isSelectedTab(AuthTabEnum.signup)
                          ? theme.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: AppText(
                        text: AppLocalizations.of(context)!.signUp,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: theme.primaryText,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
