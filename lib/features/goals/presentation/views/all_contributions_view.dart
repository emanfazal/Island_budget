import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/goals/presentation/providers/add_contribution_provider.dart';
import 'package:spender/features/goals/presentation/widgets/contribution_tile.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class AllContributionsView extends StatefulWidget {
  final String goalId;
  const AllContributionsView({required this.goalId, super.key});

  @override
  State<AllContributionsView> createState() => _AllContributionsViewState();
}

class _AllContributionsViewState extends State<AllContributionsView> {
  @override
  void initState() {
    super.initState();
    final provider =
        Provider.of<AddContributionProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 100),
        () => provider.getContributions(widget.goalId));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.primaryText, size: 22.r),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.contributions,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<AddContributionProvider>(
        builder: (context, provider, child) {
          if (provider.contributions.isEmpty) {
            return Center(
              child: AppText(
                text: AppLocalizations.of(context)!.noContributions,
                fontSize: 16.sp,
                color: theme.secondaryText,
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: ListView.builder(
              itemCount: provider.contributions.length,
              itemBuilder: (context, index) {
                final contribution = provider.contributions[index];
                return ContributionTile(contribution: contribution);
              },
            ),
          );
        },
      ),
    );
  }
}
