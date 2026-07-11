import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/profile/presentation/providers/delete_account_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:spender/common/widgets/app_text.dart';

class DeleteAccountBottomSheet extends StatefulWidget {
  const DeleteAccountBottomSheet({Key? key}) : super(key: key);

  @override
  _DeleteAccountBottomSheetState createState() => _DeleteAccountBottomSheetState();
}

class _DeleteAccountBottomSheetState extends State<DeleteAccountBottomSheet> {
  // Function to handle deletion request
  Future<void> _deleteAccount() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    try {
      // Show loading indicator
      loading(context);

      // Call the provider to delete the account
      await Provider.of<DeleteAccountProvider>(context, listen: false).deleteAccount(context);

      // Display success message
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.accountDeletedMessage,
          color: theme.success);
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          boxShadow: [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 20.0,
              spreadRadius: 12.0,
            ),
          ],
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 16),
            Icon(Icons.delete, size: 84, color: theme.error),
            SizedBox(height: 12),
            AppText(
              text: AppLocalizations.of(context)!.confirmDeleteAccount,
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: AppText(
                text: AppLocalizations.of(context)!.deleteAccountConfirmation,
                textAlign: TextAlign.center,
                fontSize: 12.0,
                color: theme.secondaryText,
                height: 1.3,
              ),
            ),
            SizedBox(height: 16),
            Divider(height: 1.0, color: theme.lineColor),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: AppText(
                      text: AppLocalizations.of(context)!.cancel,
                      color: theme.primary,
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: _deleteAccount,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: theme.error.withOpacity(0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: AppText(
                      text: AppLocalizations.of(context)!.delete,
                      color: theme.error,
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
