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
import 'package:spender/l10n/app_localizations.dart';

class TermsAndConditionsView extends StatefulWidget {
  const TermsAndConditionsView({super.key});

  @override
  State<TermsAndConditionsView> createState() => _TermsAndConditionsViewState();
}

class _TermsAndConditionsViewState extends State<TermsAndConditionsView> {
  @override
  void initState() {
    super.initState();
    // Fetch terms and conditions content when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GetDocProvider>(context, listen: false).getTerms();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final docProvider = Provider.of<GetDocProvider>(context);

    // Parse the terms and conditions data
    TermsAndConditionsData? termsData;
    if (docProvider.terms.isNotEmpty) {
      termsData = _parseTermsAndConditionsData(docProvider.terms);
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
          text: AppLocalizations.of(context)!.termsAndConditions,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: docProvider.terms.isEmpty
          ? Center(
              child: CircularProgressIndicator(
                color: theme.primary,
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    if (termsData != null) ...[
                      Center(
                        child: Column(
                          children: [
                            AppText(
                              text: termsData.title,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                              textAlign: TextAlign.center,
                            ),
                            8.hb,
                            AppText(
                              text:
                                  "${AppLocalizations.of(context)!.lastUpdated}: ${termsData.lastUpdated}",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: theme.secondaryText,
                            ),
                          ],
                        ),
                      ),
                      20.hb,

                      // Introduction
                      if (termsData.intro.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(bottom: 24.h),
                          child: AppText(
                            text: termsData.intro,
                            fontSize: 14.sp,
                            color: theme.secondaryText,
                            textAlign: TextAlign.center,
                          ),
                        ),

                      // Sections
                      ...termsData.sections.map((section) {
                        return _buildSection(section, theme);
                      }),

                      40.hb,
                    ],
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSection(TermsSection section, ThemeColors theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: AppText(
            text: section.title,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
        ),

        // Section Content (for sections without points)
        if (section.content != null && section.content!.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: AppText(
              text: section.content!,
              fontSize: 14.sp,
              color: theme.secondaryText,
            ),
          ),

        // Points List
        if (section.points.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(left: 8.w, bottom: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: section.points.map((point) {
                bool isNestedPoint = point.number.contains('.');
                int indentLevel = point.number.split('.').length - 1;

                return Padding(
                  padding:
                      EdgeInsets.only(bottom: 8.h, left: (indentLevel * 12).w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Number
                      Padding(
                        padding: EdgeInsets.only(top: 1.h, right: 8.w),
                        child: AppText(
                          text: "${point.number}.",
                          fontSize: 14.sp,
                          fontWeight:
                              isNestedPoint ? FontWeight.w400 : FontWeight.w500,
                          color: theme.primaryText,
                        ),
                      ),
                      Expanded(
                        child: AppText(
                          text: point.content,
                          fontSize: 14.sp,
                          color: theme.secondaryText,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

        24.hb,
      ],
    );
  }

  TermsAndConditionsData? _parseTermsAndConditionsData(String jsonString) {
    try {
      final decodedData = json.decode(jsonString);
      final termsJson =
          (decodedData as Map)['termsConditions'] as Map<String, dynamic>?;

      if (termsJson == null) return null;

      return TermsAndConditionsData.fromJson(termsJson);
    } catch (e) {
      log('Error parsing terms and conditions data: $e');
      return null;
    }
  }
}

// Data Model Classes for Terms and Conditions
class TermsAndConditionsData {
  final String title;
  final String lastUpdated;
  final String intro;
  final List<TermsSection> sections;

  TermsAndConditionsData({
    required this.title,
    required this.lastUpdated,
    required this.intro,
    required this.sections,
  });

  factory TermsAndConditionsData.fromJson(Map<String, dynamic> json) {
    final sectionsJson = json['sections'] as List<dynamic>? ?? [];
    return TermsAndConditionsData(
      title: json['title'] as String? ?? 'Terms and Conditions',
      lastUpdated: json['lastUpdated'] as String? ?? '',
      intro: json['intro'] as String? ?? '',
      sections: sectionsJson
          .map((section) =>
              TermsSection.fromJson(section as Map<String, dynamic>? ?? {}))
          .toList(),
    );
  }
}

class TermsSection {
  final String title;
  final String? content;
  final List<TermsPoint> points;

  TermsSection({
    required this.title,
    required this.points,
    this.content,
  });

  factory TermsSection.fromJson(Map<String, dynamic> json) {
    final pointsJson = json['points'] as List<dynamic>? ?? [];
    return TermsSection(
      title: json['title'] as String? ?? '',
      content: json['content'] as String?,
      points: pointsJson
          .map((point) =>
              TermsPoint.fromJson(point as Map<String, dynamic>? ?? {}))
          .toList(),
    );
  }
}

class TermsPoint {
  final String number;
  final String content;

  TermsPoint({
    required this.number,
    required this.content,
  });

  factory TermsPoint.fromJson(Map<String, dynamic> json) {
    return TermsPoint(
      number: json['number'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );
  }
}
