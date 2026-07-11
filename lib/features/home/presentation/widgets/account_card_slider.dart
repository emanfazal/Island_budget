import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/home/presentation/widgets/account_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AccountCardSlider extends StatefulWidget {
  const AccountCardSlider({super.key});

  @override
  State<AccountCardSlider> createState() => _AccountCardSliderState();
}

class _AccountCardSliderState extends State<AccountCardSlider> {
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) {
        return SizedBox(
          height: 139.h, // ⬅️ slightly more breathing space (fixes overflow)
          child: provider.accounts.isEmpty
              ? InkWell(
            splashColor: Colors.transparent,
            hoverColor: Colors.transparent,
            focusColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              GoRouter.of(context).push(RoutePaths.addAccount);
            },
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: theme.primaryBackground,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 30.h,
                    width: 30.h,
                    decoration: BoxDecoration(
                      color: theme.alternate,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      TablerIcons.plus,
                      color: theme.primaryText,
                      size: 24.sp,
                    ),
                  ),
                  10.hb,
                  AppText(
                    text: AppLocalizations.of(context)!.addAccount,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.primaryText,
                  ),
                ],
              ),
            ),
          )
              : CarouselSlider.builder(
            itemCount: provider.accounts.length,
            carouselController: _controller,
            itemBuilder: (context, index, realIndex) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.5.w),
              child: InkWell(
                splashColor: Colors.transparent,
                hoverColor: Colors.transparent,
                focusColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => GoRouter.of(context).push(
                  RoutePaths.accountDetail,
                  extra: provider.accounts[index],
                ),
                child: AccountsCardWidget(
                  account: provider.accounts[index],
                ),
              ),
            ),
            options: CarouselOptions(
              height: double.infinity, // ✅ KEY FIX
              viewportFraction: 0.83,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration:
              const Duration(milliseconds: 900),
              scrollPhysics: const BouncingScrollPhysics(),
            ),
          ),
        );
      },
    );
  }

}
