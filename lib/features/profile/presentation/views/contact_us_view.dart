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
import 'package:url_launcher/url_launcher.dart';

class ContactUsView extends StatefulWidget {
  const ContactUsView({super.key});

  @override
  State<ContactUsView> createState() => _ContactUsViewState();
}

class _ContactUsViewState extends State<ContactUsView> {
  @override
  void initState() {
    super.initState();
    // Fetch contact us content when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GetDocProvider>(context, listen: false).getContactUs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final docProvider = Provider.of<GetDocProvider>(context);

    // Parse the contact us data
    ContactUsData? contactUsData;
    if (docProvider.contactUs.isNotEmpty) {
      contactUsData = _parseContactUsData(docProvider.contactUs);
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
          text: AppLocalizations.of(context)!.contactUs,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: docProvider.contactUs.isEmpty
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
                    if (contactUsData != null) ...[
                      Center(
                        child: Column(
                          children: [
                            AppText(
                              text: contactUsData.title,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                              textAlign: TextAlign.center,
                            ),
                            8.hb,
                            AppText(
                              text:
                                  "${AppLocalizations.of(context)!.lastUpdated}: ${contactUsData.lastUpdated}",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: theme.secondaryText,
                            ),
                          ],
                        ),
                      ),
                      20.hb,

                      // Introduction
                      if (contactUsData.intro.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(bottom: 24.h),
                          child: AppText(
                            text: contactUsData.intro,
                            fontSize: 14.sp,
                            color: theme.secondaryText,
                            textAlign: TextAlign.center,
                          ),
                        ),

                      // Sections
                      ...contactUsData.sections.map((section) {
                        return _buildSection(section, theme);
                      }),

                      // Closing
                      if (contactUsData.closing.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 24.h),
                          child: AppText(
                            text: contactUsData.closing,
                            fontSize: 14.sp,
                            color: theme.primaryText,
                            fontStyle: FontStyle.italic,
                            textAlign: TextAlign.center,
                          ),
                        ),

                      40.hb,
                    ],
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSection(ContactUsSection section, ThemeColors theme) {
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
            padding: EdgeInsets.only(bottom: 12.h),
            child: AppText(
              text: section.content,
              fontSize: 14.sp,
              color: theme.secondaryText,
            ),
          ),

        // Points List
        if (section.points.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(left: 8.w, bottom: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: section.points.map((point) {
                bool isEmail = point.content.contains('@') &&
                    (point.content.contains('mailto:') ||
                        RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b')
                            .hasMatch(point.content));
                bool isUrl = point.content.contains('http') ||
                    point.content.contains('.com') ||
                    point.content.contains('www.');

                return Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Number
                      Padding(
                        padding: EdgeInsets.only(top: 1.h, right: 8.w),
                        child: AppText(
                          text: "${point.number}.",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: theme.primaryText,
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: isEmail || isUrl
                              ? () => _handleLinkTap(point.content, theme)
                              : null,
                          child: AppText(
                            text: point.content,
                            fontSize: 14.sp,
                            color: isEmail || isUrl
                                ? theme.primary
                                : theme.secondaryText,
                            textDecoration: isEmail || isUrl
                                ? TextDecoration.underline
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  Future<void> _handleLinkTap(String content, ThemeColors theme) async {
    String url = content;

    // Extract email from text if it contains "Email: "
    if (content.contains('Email: ')) {
      url = content.replaceFirst('Email: ', '');
    }

    // Extract URL from text
    if (content.contains('Visit: ')) {
      url = content.replaceFirst('Visit: ', '');
    }

    // Handle email addresses
    if (url.contains('@') && !url.contains('mailto:')) {
      url = 'mailto:$url';
    }

    // Handle social media handles
    if (url.contains('@') && !url.contains('mailto:')) {
      if (url.contains('twitter.com') || url.startsWith('@')) {
        url = 'https://twitter.com/${url.replaceFirst('@', '')}';
      }
    }

    // Add https if missing
    if ((url.contains('.com') || url.contains('.app')) &&
        !url.startsWith('http')) {
      url = 'https://$url';
    }

    await _launchUrl(url);
  }

  Future<void> _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      log('Error launching URL: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.couldNotOpenLink),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  ContactUsData? _parseContactUsData(String jsonString) {
    try {
      final decodedData = json.decode(jsonString);
      final contactUsJson =
          (decodedData as Map)['contactUs'] as Map<String, dynamic>?;

      if (contactUsJson == null) return null;

      return ContactUsData.fromJson(contactUsJson);
    } catch (e) {
      log('Error parsing contact us data: $e');
      return null;
    }
  }
}

// Data Model Classes for Contact Us
class ContactUsData {
  final String title;
  final String lastUpdated;
  final String intro;
  final String closing;
  final List<ContactUsSection> sections;

  ContactUsData({
    required this.title,
    required this.lastUpdated,
    required this.intro,
    required this.closing,
    required this.sections,
  });

  factory ContactUsData.fromJson(Map<String, dynamic> json) {
    final sectionsJson = json['sections'] as List<dynamic>? ?? [];
    return ContactUsData(
      title: json['title'] as String? ?? 'Contact Us',
      lastUpdated: json['lastUpdated'] as String? ?? '',
      intro: json['intro'] as String? ?? '',
      closing: json['closing'] as String? ?? '',
      sections: sectionsJson
          .map((section) =>
              ContactUsSection.fromJson(section as Map<String, dynamic>? ?? {}))
          .toList(),
    );
  }
}

class ContactUsSection {
  final String title;
  final String content;
  final List<ContactUsPoint> points;

  ContactUsSection({
    required this.title,
    required this.content,
    required this.points,
  });

  factory ContactUsSection.fromJson(Map<String, dynamic> json) {
    final pointsJson = json['points'] as List<dynamic>? ?? [];
    return ContactUsSection(
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      points: pointsJson
          .map((point) =>
              ContactUsPoint.fromJson(point as Map<String, dynamic>? ?? {}))
          .toList(),
    );
  }
}

class ContactUsPoint {
  final String number;
  final String content;

  ContactUsPoint({
    required this.number,
    required this.content,
  });

  factory ContactUsPoint.fromJson(Map<String, dynamic> json) {
    return ContactUsPoint(
      number: json['number'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );
  }
}
