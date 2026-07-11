import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class StreakProfileCard extends StatelessWidget {
  const StreakProfileCard({super.key});

  // Helper method to get streak level based on requirements
  String _getStreakLevel(int streak) {
    if (streak <= 6) return 'Beginner';
    if (streak <= 29) return 'Consistent';
    if (streak <= 59) return 'Disciplined';
    if (streak <= 89) return 'Focused';
    if (streak <= 364) return 'Elite';
    return 'Expert';
  }

  // Helper method to get days until next level based on requirements
  Map<String, dynamic> _getStreakProgressData(int streak) {
    String level = _getStreakLevel(streak);
    int currentLevelStart = 0;
    int nextLevelThreshold = 30; // Default for Beginner to Consistent

    switch (level) {
      case 'Beginner':
        currentLevelStart = 0;
        nextLevelThreshold = 7;
        break;
      case 'Consistent':
        currentLevelStart = 7;
        nextLevelThreshold = 30;
        break;
      case 'Disciplined':
        currentLevelStart = 30;
        nextLevelThreshold = 60;
        break;
      case 'Focused':
        currentLevelStart = 60;
        nextLevelThreshold = 90;
        break;
      case 'Elite':
        currentLevelStart = 90;
        nextLevelThreshold = 365;
        break;
      case 'Expert':
        currentLevelStart = 365;
        nextLevelThreshold = 365; // Expert is the final level
        break;
    }

    // For Expert level, progress is always complete
    if (level == 'Expert') {
      return {
        'level': level,
        'progress': 1.0,
        'currentStreakInLevel': 0,
        'daysLeft': 0,
        'levelRange': '365+ days',
      };
    }

    int currentStreakInLevel = streak - currentLevelStart;
    int daysLeft = nextLevelThreshold - streak;
    double progress =
        currentStreakInLevel / (nextLevelThreshold - currentLevelStart);

    // Format level range text
    String levelRange = level == 'Beginner'
        ? '0-6 days'
        : '$currentLevelStart-${nextLevelThreshold - 1} days';

    return {
      'level': level,
      'progress': progress,
      'currentStreakInLevel': currentStreakInLevel,
      'daysLeft': daysLeft,
      'levelRange': levelRange,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, child) {
        final int streak = profileProvider.user?.streak ?? 0;
        final progressData = _getStreakProgressData(streak);
        final String level = progressData['level'];
        final double progress = progressData['progress'];
        final int daysLeft = progressData['daysLeft'];
        final String levelRange = progressData['levelRange'];

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Profile Image
            Container(
              width: 90.r,
              height: 90.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: theme.primary, width: 1.w),
              ),
              child: ClipOval(
                child: Image.network(
                  profileProvider.user?.imageUrl ??
                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/0xnnmybw2a09/Avatar-23.jpeg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: theme.secondaryBackground,
                    child: Icon(Icons.person,
                        size: 40.r, color: theme.secondaryText),
                  ),
                ),
              ),
            ),

            8.hb,

            // Name
            AppText(
              text: profileProvider.user?.name ?? "Your Name",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
              textAlign: TextAlign.center,
            ),

            2.hb,

            // Email
            AppText(
              text: profileProvider.user?.email ?? "example@spender.com",
              fontSize: 12.sp,
              color: theme.secondaryText,
              textAlign: TextAlign.center,
            ),

            12.hb,

            // Streak Progress Container
            Container(
              padding: EdgeInsets.all(16.r),
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                    color: theme.primary.withValues(alpha: 0.1), width: 1.w),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title with fire icon
                  Row(
                    children: [
                      Icon(
                        Icons.local_fire_department,
                        size: 18.r,
                        color: theme.warning,
                      ),
                      4.hb,
                      AppText(
                        text: 'Streak Progress',
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                        color: theme.primaryText,
                      ),
                    ],
                  ),

                  8.hb,

                  // Level display
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: 'Level: $level',
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: theme.primaryText,
                      ),
                      AppText(
                        text: levelRange,
                        fontSize: 10.sp,
                        color: theme.secondaryText,
                      ),
                    ],
                  ),

                  8.hb,

                  // Progress bar with current streak
                  Stack(
                    children: [
                      // Background track
                      Container(
                        height: 20.h,
                        decoration: BoxDecoration(
                          color: theme.warning.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),

                      // Progress fill
                      Container(
                        height: 20.h,
                        width: MediaQuery.of(context).size.width *
                            0.8 *
                            (progress),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              theme.warning,
                              Color.lerp(theme.warning, Colors.orange, 0.5)!,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(10.r),
                          boxShadow: [
                            BoxShadow(
                              color: theme.warning.withValues(alpha: 0.3),
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),

                      // Current streak indicator
                      // if (progress > 0)
                      //   Positioned(
                      //     right: 8.w,
                      //     top: 0,
                      //     bottom: 0,
                      //     child: Container(
                      //       width: 3.w,
                      //       color: Colors.white.withValues(alpha: 0.8),
                      //     ),
                      //   ),
                    ],
                  ),

                  8.hb,

                  // Streak counter and days left
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: '$streak-Day Streak',
                        fontWeight: FontWeight.w600,
                        fontSize: 12.sp,
                        color: theme.warning,
                      ),
                      if (level != 'Expert')
                        AppText(
                          text: '$daysLeft days until next level',
                          fontSize: 10.sp,
                          color: theme.secondaryText,
                        )
                      else
                        AppText(
                          text: 'Maximum level reached!',
                          fontSize: 10.sp,
                          color: theme.success,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
