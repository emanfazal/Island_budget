import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class ComingSoonView extends StatelessWidget {
  const ComingSoonView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Scaffold(
      backgroundColor: theme.secondary,
      body: Center(
        child: AppText(
            text: AppLocalizations.of(context)!.comingSoon,
            color: theme.primaryText),
      ),
    );
  }
}
