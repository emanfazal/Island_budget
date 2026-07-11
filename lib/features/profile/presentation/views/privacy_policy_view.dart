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

class PrivacyPolicyView extends StatefulWidget {
  const PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  @override
  void initState() {
    super.initState();
    // Fetch privacy policy content when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GetDocProvider>(context, listen: false).getPrivacyPolicy();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final docProvider = Provider.of<GetDocProvider>(context);

    // Parse the privacy policy data
    PrivacyPolicyData? privacyPolicyData;
    if (docProvider.privacyPolicy.isNotEmpty) {
      privacyPolicyData = _parsePrivacyPolicyData(docProvider.privacyPolicy);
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
          text: AppLocalizations.of(context)!.privacyPolicy,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: docProvider.privacyPolicy.isEmpty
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
                    if (privacyPolicyData != null) ...[
                      Center(
                        child: Column(
                          children: [
                            AppText(
                              text: privacyPolicyData.title,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                              textAlign: TextAlign.center,
                            ),
                            8.hb,
                            AppText(
                              text:
                                  "${AppLocalizations.of(context)!.lastUpdated}: ${privacyPolicyData.lastUpdated}",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: theme.secondaryText,
                            ),
                          ],
                        ),
                      ),
                      20.hb,

                      // Introduction
                      if (privacyPolicyData.intro.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(bottom: 24.h),
                          child: AppText(
                            text: privacyPolicyData.intro,
                            fontSize: 14.sp,
                            color: theme.secondaryText,
                            textAlign: TextAlign.center,
                          ),
                        ),

                      // Sections
                      ...privacyPolicyData.sections.map((section) {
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

  Widget _buildSection(PrivacyPolicySection section, ThemeColors theme) {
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

        // Section Content
        if (section.content.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: AppText(
              text: section.content,
              fontSize: 14.sp,
              color: theme.secondaryText,
            ),
          ),

        // Points List
        if (section.points.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(left: 16.w, bottom: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: section.points.map((point) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 4.r,
                        height: 4.r,
                        margin: EdgeInsets.only(top: 10.h, right: 12.w),
                        decoration: BoxDecoration(
                          color: theme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: AppText(
                          text: point,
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

        // Subsections
        if (section.subsections.isNotEmpty)
          Column(
            children: section.subsections.map((subsection) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Subsection Title
                    Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: AppText(
                        text: subsection.title,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                    ),

                    // Subsection Content
                    if (subsection.content.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: AppText(
                          text: subsection.content,
                          fontSize: 14.sp,
                          color: theme.secondaryText,
                        ),
                      ),

                    // Subsection Points
                    if (subsection.points.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(left: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: subsection.points.map((point) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 6.h),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 4.r,
                                    height: 4.r,
                                    margin:
                                        EdgeInsets.only(top: 9.h, right: 10.w),
                                    decoration: BoxDecoration(
                                      color: theme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Expanded(
                                    child: AppText(
                                      text: point,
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
                  ],
                ),
              );
            }).toList(),
          ),

        24.hb,
      ],
    );
  }

  PrivacyPolicyData? _parsePrivacyPolicyData(String jsonString) {
    try {
      final decodedData = json.decode(jsonString);
      final privacyPolicyJson =
          (decodedData as Map)['privacyPolicy'] as Map<String, dynamic>?;

      if (privacyPolicyJson == null) return null;

      return PrivacyPolicyData.fromJson(privacyPolicyJson);
    } catch (e) {
      log('Error parsing privacy policy data: $e');
      return null;
    }
  }
}

// Data Model Classes
class PrivacyPolicyData {
  final String title;
  final String lastUpdated;
  final String intro;
  final List<PrivacyPolicySection> sections;

  PrivacyPolicyData({
    required this.title,
    required this.lastUpdated,
    required this.intro,
    required this.sections,
  });

  factory PrivacyPolicyData.fromJson(Map<String, dynamic> json) {
    final sectionsJson = json['sections'] as List<dynamic>? ?? [];
    return PrivacyPolicyData(
      title: json['title'] as String? ?? 'Privacy Policy',
      lastUpdated: json['lastUpdated'] as String? ?? '',
      intro: json['intro'] as String? ?? '',
      sections: sectionsJson
          .map((section) => PrivacyPolicySection.fromJson(
              section as Map<String, dynamic>? ?? {}))
          .toList(),
    );
  }
}

class PrivacyPolicySection {
  final String title;
  final String content;
  final List<String> points;
  final List<PrivacyPolicySubsection> subsections;

  PrivacyPolicySection({
    required this.title,
    required this.content,
    required this.points,
    required this.subsections,
  });

  factory PrivacyPolicySection.fromJson(Map<String, dynamic> json) {
    final pointsJson = json['points'] as List<dynamic>? ?? [];
    final subsectionsJson = json['subsections'] as List<dynamic>? ?? [];
    return PrivacyPolicySection(
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      points: pointsJson.map((point) => point.toString()).toList(),
      subsections: subsectionsJson
          .map((subsection) => PrivacyPolicySubsection.fromJson(
              subsection as Map<String, dynamic>? ?? {}))
          .toList(),
    );
  }
}

class PrivacyPolicySubsection {
  final String title;
  final String content;
  final List<String> points;

  PrivacyPolicySubsection({
    required this.title,
    required this.content,
    required this.points,
  });

  factory PrivacyPolicySubsection.fromJson(Map<String, dynamic> json) {
    final pointsJson = json['points'] as List<dynamic>? ?? [];
    return PrivacyPolicySubsection(
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      points: pointsJson.map((point) => point.toString()).toList(),
    );
  }
}
