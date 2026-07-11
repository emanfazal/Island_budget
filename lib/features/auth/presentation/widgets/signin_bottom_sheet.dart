import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/common/widgets/app_text.dart';

class AccountDeletedBottomSheet extends StatelessWidget {
  const AccountDeletedBottomSheet({Key? key}) : super(key: key);

  void _contactSupport(BuildContext context) {
    Navigator.pop(context); // Close bottom sheet first
    // Implement your support navigation/email logic here
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Important for bottom sheet height
            children: [
              Icon(Icons.error_outline, size: 84, color: theme.error),
              const SizedBox(height: 12),
              AppText(
                text: AppLocalizations.of(context)!.accountDeletedMessage,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: AppText(
                  text: AppLocalizations.of(context)!.accountDeletedDescription,
                  textAlign: TextAlign.center,
                  fontSize: 14,
                  color: theme.secondaryText,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: AppText(
                        text: AppLocalizations.of(context)!.cancel,
                        color: theme.primary,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextButton(
                      onPressed: () => _contactSupport(context),
                      style: TextButton.styleFrom(
                        backgroundColor: theme.primary.withOpacity(0.1),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: AppText(
                        text: AppLocalizations.of(context)!.contactSupport,
                        color: theme.primary,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
