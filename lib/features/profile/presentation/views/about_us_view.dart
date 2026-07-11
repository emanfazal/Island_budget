import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/providers/get_doc_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';

class AboutUsView extends StatefulWidget {
  const AboutUsView({super.key});

  @override
  State<AboutUsView> createState() => _AboutUsViewState();
}

class _AboutUsViewState extends State<AboutUsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GetDocProvider>(context, listen: false).getAboutUs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final docProvider = Provider.of<GetDocProvider>(context);

    AboutUsData? aboutUsData;
    if (docProvider.aboutus.isNotEmpty) {
      aboutUsData = _parseAboutUsData(docProvider.aboutus);
    }

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: theme.primaryText,
            size: 24.r,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.aboutUs,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: docProvider.aboutus.isEmpty
          ? Center(
              child: CircularProgressIndicator(color: theme.primary),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LOGO
                    Center(
                      child: Image.asset(
                        Assets.pngs.spendrLogo.path,
                        width: 150.r,
                        height: 150.r,
                      ),
                    ),
                    20.hb,

                    // APP NAME + VERSION
                    Center(
                      child: Column(
                        children: [
                          AppText(
                            text: AppLocalizations.of(context)!.islandBudget,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                          ),
                          4.hb,
                          AppText(
                            text:
                                "Version 1.0.0.1 ${AppLocalizations.of(context)!.live}",
                            fontSize: 12.sp,
                            color: theme.secondaryText,
                          ),
                        ],
                      ),
                    ),

                    20.hb,
                    Divider(color: theme.alternate),
                    20.hb,

                    if (aboutUsData != null) ...[
                      /// ABOUT SECTION
                      _buildSection(
                        title: aboutUsData.about.title,
                        content: aboutUsData.about.content,
                        theme: theme,
                      ),

                      /// CONTACT SECTION
                      _buildSection(
                        title: aboutUsData.contact.title,
                        content:
                            "${AppLocalizations.of(context)!.email}: ${aboutUsData.contact.email}\n\n"
                            "${AppLocalizations.of(context)!.businessHours}: ${aboutUsData.contact.businessHours}\n\n"
                            "${aboutUsData.contact.responseTime}",
                        theme: theme,
                      ),

                      /// PRIVACY POLICY
                      _buildSection(
                        title: aboutUsData.privacy.title,
                        content:
                            "${AppLocalizations.of(context)!.lastUpdated}: ${aboutUsData.privacy.lastUpdated}\n\n"
                            "${aboutUsData.privacy.content}",
                        theme: theme,
                      ),

                      /// TERMS & CONDITIONS
                      _buildSection(
                        title: aboutUsData.terms.title,
                        content:
                            "${AppLocalizations.of(context)!.lastUpdated}: ${aboutUsData.terms.lastUpdated}\n\n"
                            "${aboutUsData.terms.content}",
                        theme: theme,
                      ),
                    ],

                    40.hb,
                  ],
                ),
              ),
            ),
    );
  }

  AboutUsData? _parseAboutUsData(String jsonString) {
    try {
      final decodedData = json.decode(jsonString);
      final aboutUsJson =
          (decodedData as Map)['aboutUs'] as Map<String, dynamic>?;

      if (aboutUsJson == null) return null;

      return AboutUsData.fromJson(aboutUsJson);
    } catch (e) {
      log("Error parsing AboutUs: $e");
      return null;
    }
  }

  Widget _buildSection({
    required String title,
    required String content,
    required ThemeColors theme,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: title,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
          12.hb,
          AppText(
            text: content,
            fontSize: 14.sp,
            color: theme.secondaryText,
          ),
          24.hb,
        ],
      ),
    );
  }
}

//
// ─────────────────────────────────────────────
//   DATA MODELS FOR NEW JSON FORMAT
// ─────────────────────────────────────────────
//

class AboutUsData {
  final AboutSection about;
  final ContactSection contact;
  final PrivacySection privacy;
  final TermsSection terms;

  AboutUsData({
    required this.about,
    required this.contact,
    required this.privacy,
    required this.terms,
  });

  factory AboutUsData.fromJson(Map<String, dynamic> json) {
    return AboutUsData(
      about: AboutSection.fromJson(json['about']),
      contact: ContactSection.fromJson(json['contact']),
      privacy: PrivacySection.fromJson(json['privacy']),
      terms: TermsSection.fromJson(json['terms']),
    );
  }
}

class AboutSection {
  final String title;
  final String content;

  AboutSection({required this.title, required this.content});

  factory AboutSection.fromJson(Map<String, dynamic> json) {
    return AboutSection(
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }
}

class ContactSection {
  final String title;
  final String email;
  final String businessHours;
  final String responseTime;

  ContactSection({
    required this.title,
    required this.email,
    required this.businessHours,
    required this.responseTime,
  });

  factory ContactSection.fromJson(Map<String, dynamic> json) {
    return ContactSection(
      title: json['title'] ?? '',
      email: json['email'] ?? '',
      businessHours: json['businessHours'] ?? '',
      responseTime: json['responseTime'] ?? '',
    );
  }
}

class PrivacySection {
  final String title;
  final String lastUpdated;
  final String content;

  PrivacySection({
    required this.title,
    required this.lastUpdated,
    required this.content,
  });

  factory PrivacySection.fromJson(Map<String, dynamic> json) {
    return PrivacySection(
      title: json['title'] ?? '',
      lastUpdated: json['lastUpdated'] ?? '',
      content: json['content'] ?? '',
    );
  }
}

class TermsSection {
  final String title;
  final String lastUpdated;
  final String content;

  TermsSection({
    required this.title,
    required this.lastUpdated,
    required this.content,
  });

  factory TermsSection.fromJson(Map<String, dynamic> json) {
    return TermsSection(
      title: json['title'] ?? '',
      lastUpdated: json['lastUpdated'] ?? '',
      content: json['content'] ?? '',
    );
  }
}
