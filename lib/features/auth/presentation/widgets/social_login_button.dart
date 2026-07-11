import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class SocialLoginBtnWidget extends StatefulWidget {
  const SocialLoginBtnWidget({
    required this.logo,
    super.key,
    this.color,
  });

  final String? logo;
  final Color? color;

  @override
  State<SocialLoginBtnWidget> createState() => _SocialLoginBtnWidgetState();
}

class _SocialLoginBtnWidgetState extends State<SocialLoginBtnWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(0.0),
            child: SvgPicture.asset(
              widget.logo!,
              width: 22.0,
              height: 22.0,
              colorFilter: widget.color == null
                  ? null
                  : ColorFilter.mode(widget.color!, BlendMode.srcIn),
            ),
          ),
        ],
      ),
    );
  }
}
