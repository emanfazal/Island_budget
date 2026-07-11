import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

class SelectCategoryBottomSheet extends StatefulWidget {
  final ValueChanged<CategoryEnum> onCategorySelected;

  const SelectCategoryBottomSheet({
    required this.onCategorySelected,
    super.key,
  });

  @override
  State<SelectCategoryBottomSheet> createState() =>
      _SelectCategoryBottomSheetState();
}

class _SelectCategoryBottomSheetState extends State<SelectCategoryBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Container(
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.r),
          topRight: Radius.circular(12.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Title
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: AppLocalizations.of(context)!.categories,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.primaryText,
                ),
                IconButton(
                  icon: Icon(
                    Icons.close,
                    size: 24.sp,
                    color: theme.secondaryText,
                  ),
                  onPressed: () => GoRouter.of(context).pop(),
                ),
              ],
            ),
          ),

          Divider(
            height: 1.h,
            color: theme.primaryBackground.withValues(alpha: 0.5),
          ),

          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: 16.h,
                left: 16.w,
                right: 16.w,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 16.h),
                  ...CategoryGroup.values.map((group) {
                    return Column(
                      children: [
                        _buildCategorySection(
                          context,
                          group: group,
                          categories: CategoryEnum.getByGroup(group),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(
    BuildContext context, {
    required CategoryGroup group,
    required List<CategoryEnum> categories,
  }) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Section Title with Emoji
            Padding(
              padding: EdgeInsets.only(left: 4.w, bottom: 16.h),
              child: Row(
                children: [
                  // Emoji
                  Container(
                    width: 24.r,
                    height: 24.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Center(
                      child: Text(
                        group.emoji,
                        style: TextStyle(fontSize: 16.sp),
                      ),
                    ),
                  ),
                  8.wb,
                  // Title
                  Expanded(
                    child: AppText(
                      text: group.displayName,
                      color: theme.secondaryText,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            /// Grid
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8.w,
                mainAxisSpacing: 8.h,
                childAspectRatio: 0.86,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return _buildCategoryCard(
                  context,
                  category: categories[index],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required CategoryEnum category,
  }) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return InkWell(
      onTap: () {
        widget.onCategorySelected(category);
        GoRouter.of(context).pop();
      },
      borderRadius: BorderRadius.circular(8.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Icon
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: category.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20.r),
            ),
            alignment: Alignment.center,
            child: Icon(
              category.icon,
              size: 24.sp,
              color: category.color.withValues(alpha: 1),
            ),
          ),

          SizedBox(height: 6.h),

          /// Name
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: AppText(
              text: category.title(),
              color: theme.primaryText,
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
