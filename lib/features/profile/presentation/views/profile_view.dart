import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/bottom_sheets/delete_account_bottomsheet.dart';
import 'package:spender/features/profile/presentation/bottom_sheets/logout_bottomsheet.dart';
import 'package:spender/features/profile/presentation/widgets/dark_mode_button.dart';
import 'package:spender/features/profile/presentation/widgets/setting_option_tile.dart';
import 'package:spender/features/profile/presentation/widgets/streak_profile_card.dart';
import 'package:spender/features/theme/presentation/enums/app_theme_enum.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: AppText(
            text: AppLocalizations.of(context)!.myProfile,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Column(
                  children: [
                    // Profile Picture & Name
                    StreakProfileCard(),

                    16.hb,

                    // Profile Settings Section 1
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.secondaryBackground,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () {
                                GoRouter.of(context)
                                    .push(RoutePaths.editProfile);
                              },
                              child: SettingOptionTile(
                                icon: Icon(
                                  TablerIcons.user,
                                  size: 20.sp,
                                  color: theme.primaryText,
                                ),
                                title:
                                    AppLocalizations.of(context)!.editProfile,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Divider(
                                  height: 1, color: theme.alternate, indent: 40),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () {
                                GoRouter.of(context)
                                    .push(RoutePaths.notificationSetting);
                              },
                              child: SettingOptionTile(
                                icon: Icon(
                                  TablerIcons.bell,
                                  size: 20.sp,
                                  color: theme.primaryText,
                                ),
                                title:
                                    AppLocalizations.of(context)!.notification,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.0),

                    // Profile Settings Section 2
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.secondaryBackground,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () {
                                GoRouter.of(context).push(RoutePaths.security);
                              },
                              child: SettingOptionTile(
                                icon: Icon(
                                  TablerIcons.shield_check,
                                  size: 20.sp,
                                  color: theme.primaryText,
                                ),
                                title: AppLocalizations.of(context)!.security,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Divider(
                                  height: 1, color: theme.alternate, indent: 40),
                            ),                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () {
                                GoRouter.of(context).push(RoutePaths.languageSelectionView);

                              },
                              child: SettingOptionTile(
                                icon: Icon(
                                  TablerIcons.language,
                                  size: 20.sp,
                                  color: theme.primaryText,
                                ),
                                title: AppLocalizations.of(context)!.language,
                                subtitle: AppLocalizations.of(context)!.english,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Divider(
                                  height: 1, color: theme.alternate, indent: 40),
                            ),                            // Dark Mode Toggle
                            Consumer<ThemeProvider>(
                              builder: (context, themeProvider, _) => Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10.w, vertical: 8.h),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 34,
                                          height: 34,
                                          decoration: BoxDecoration(
                                            color: theme.primaryBackground,
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: Icon(
                                            themeProvider.mode ==
                                                    AppThemeEnum.dark
                                                ? Icons.wb_sunny
                                                : Icons.dark_mode,
                                            size: 20,
                                            color: theme.primaryText,
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        AppText(
                                            text: AppLocalizations.of(context)!
                                                .darkMode,
                                            fontSize: 13,
                                            color: theme.primaryText,
                                            fontWeight: FontWeight.w600),
                                      ],
                                    ),
                                    DarkModeButton(
                                      active: themeProvider.mode ==
                                          AppThemeEnum.dark,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.0),

                    // About / Logout Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.secondaryBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () {
                                GoRouter.of(context)
                                    .push(RoutePaths.termsAndConditions);
                              },
                              child: SettingOptionTile(
                                icon: Icon(TablerIcons.alert_triangle,
                                    color: theme.primaryText, size: 19.sp),
                                title: AppLocalizations.of(context)!
                                    .termsAndConditions,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Divider(
                                  height: 1, color: theme.alternate, indent: 40),
                            ),                            InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  GoRouter.of(context)
                                      .push(RoutePaths.aboutSpender);
                                },
                                child: SettingOptionTile(
                                  icon: Icon(TablerIcons.info_circle,
                                      color: theme.primaryText, size: 19.sp),
                                  title: AppLocalizations.of(context)!
                                      .aboutIslandBudget,
                                  subtitle: 'v1.0.0',
                                )),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Divider(
                                  height: 1, color: theme.alternate, indent: 40),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await showModalBottomSheet<void>(
                                  isScrollControlled: true,
                                  backgroundColor: Color(0x34000000),
                                  context: context,
                                  builder: (context) {
                                    return GestureDetector(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: LogoutBottomsheet(),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: SettingOptionTile(
                                icon: Icon(
                                  TablerIcons.logout,
                                  size: 20.sp,
                                  color: theme.error,
                                ),
                                title: AppLocalizations.of(context)!.logout,
                                textColor: theme.error,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Divider(
                                  height: 1, color: theme.alternate, indent: 40),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await showModalBottomSheet<void>(
                                  isScrollControlled: true,
                                  backgroundColor: Color(0x34000000),
                                  context: context,
                                  builder: (context) {
                                    return GestureDetector(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: DeleteAccountBottomSheet(),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: SettingOptionTile(
                                icon: Icon(
                                  Icons.delete,
                                  size: 20.sp,
                                  color: theme.error,
                                ),
                                title: AppLocalizations.of(context)!.confirmDeleteAccount,
                                textColor: theme.error,
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                    150.hb,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
