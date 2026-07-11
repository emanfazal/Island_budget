import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class LanguageSelectionView extends StatefulWidget {
  @override
  _LanguageSelectionViewState createState() => _LanguageSelectionViewState();
}

class _LanguageSelectionViewState extends State<LanguageSelectionView> {
  String _selectedLanguage = 'English'; // Default language

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: AppText(
          text: AppLocalizations.of(context)!.language,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),

            // Language selection
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: theme.primary,
              ),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Radio<String>(
                  value: 'English',
                  groupValue: _selectedLanguage,
                  onChanged: (String? value) {
                    setState(() {
                      _selectedLanguage = value!;
                    });
                  },
                  activeColor: theme.primary,
                ),
                title: AppText(
                  text: AppLocalizations.of(context)!.english,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.primaryText,
                ),
                trailing: Container(

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: theme.primaryText,
                      width: 1,
                    ),
                  ),
                  child: CountryFlag.fromCountryCode(
                    'US',
                    theme: const ImageTheme(
                      shape: RoundedRectangle(6),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
