import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ReportAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ReportAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<ProfileProvider>(
      builder: (context, provider, child) => AppBar(
        backgroundColor: theme.secondaryBackground,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 32.r,
                  height: 32.r,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Image.network(
                    provider.user?.imageUrl ??
                        "https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/0xnnmybw2a09/Avatar-23.jpeg",
                    fit: BoxFit.cover,
                  ),
                ),
                10.wb,
                Row(
                  children: [
                    RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                          children: [
                            TextSpan(
                              text: "${AppLocalizations.of(context)!.hi} ",
                              style: TextStyle(
                                  color: theme.secondaryText,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400),
                            ),
                            TextSpan(
                              text: provider.user?.name ??
                                  AppLocalizations.of(context)!.yourName,
                            )
                          ],
                          style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ],
            ),
            InkWell(
              onTap: () {
                GoRouter.of(context).push(RoutePaths.searchTransaction);
              },
              borderRadius: BorderRadius.circular(10.r),
              child: Container(
                width: 34.w,
                height: 34.w,
                decoration: BoxDecoration(
                  border: Border.all(color: theme.alternate),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                alignment: Alignment.center,
                child: Icon(
                  TablerIcons.search,
                  color: theme.primaryText,
                  size: 18.sp,
                ),
              ),
            ),
          ],
        ),
        actions: [],
        centerTitle: false,
        elevation: 0.0,
      ),
    );
  }
}
