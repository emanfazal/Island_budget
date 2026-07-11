import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class CommonAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPress;
  final Color? backgroundColor;
  final Color? titleColor;
  final Color? backButtonBackground;
  final Color? backButtonIconColor;
  final bool showBackButton;

  const CommonAppbar({
    required this.title,
    this.onBackPress,
    this.backgroundColor,
    this.titleColor,
    this.backButtonBackground,
    this.backButtonIconColor,
    this.showBackButton = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      automaticallyImplyLeading: !showBackButton,
      iconTheme: IconThemeData(
        color: backButtonIconColor ?? theme.primary, // 👈 force white
      ),
      title: Padding(
        padding: EdgeInsets.only(top: 10.h),
        child: AppText(
          text: title,
          fontSize: 22.sp,
          // fontFamily: "Coolvetica",
          fontWeight: FontWeight.w500,
          color: titleColor ?? theme.primaryText,
        ),
      ),
      centerTitle: true,
      leading: showBackButton
          ? IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: backButtonIconColor ?? theme.primaryText,
              ),
              onPressed: onBackPress ?? () => Navigator.of(context).pop(),
            )
          : null,
      flexibleSpace: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        color: backgroundColor ?? theme.primaryText,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
