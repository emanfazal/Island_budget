import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:spender/common/provider/calender_date_select_provider.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/add_transactions/presentation/providers/search_transaction_provider.dart';
import 'package:spender/features/auth/domain/data/auth_remote_datasource.dart';
import 'package:spender/features/auth/presentation/providers/apple_signin_provider.dart';
import 'package:spender/features/auth/presentation/providers/auth_provider.dart';
import 'package:spender/features/auth/presentation/providers/fcm_token_provider.dart';
import 'package:spender/features/auth/presentation/providers/google_signin_provider.dart';
import 'package:spender/features/auth/presentation/providers/reset_password_provider.dart';
import 'package:spender/features/auth/presentation/providers/signin_provider.dart';
import 'package:spender/features/auth/presentation/providers/signup_provider.dart';
import 'package:spender/features/auth/presentation/providers/welcome_animation_provider.dart';
import 'package:spender/features/bottomNavbar/presentation/providers/bottom_navbar_provider.dart';
import 'package:spender/features/goals/presentation/providers/add_contribution_provider.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/home/presentation/providers/home_animation_provider.dart';
import 'package:spender/features/notifications/presentation/providers/notification_provider.dart';
import 'package:spender/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:spender/features/profile/presentation/providers/biometric_provider.dart';
import 'package:spender/features/profile/presentation/providers/delete_account_provider.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/features/profile/presentation/providers/feed_back_provider.dart';
import 'package:spender/features/profile/presentation/providers/get_doc_provider.dart';
import 'package:spender/features/profile/presentation/providers/language_provider.dart';
import 'package:spender/features/profile/presentation/providers/logout_provider.dart';
import 'package:spender/features/profile/presentation/providers/notification_setting_provider.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/profile/presentation/providers/security_provider.dart';
import 'package:spender/features/report/presentation/providers/report_provider.dart';
import 'package:spender/features/splash/presentation/providers/splash_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class AllProviders {
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (context) => AuthProvider()),
    ChangeNotifierProvider(create: (context) => GoalProvider()),
    ChangeNotifierProvider(create: (context) => ThemeProvider()),
    ChangeNotifierProvider(create: (context) => SigninProvider()),
    ChangeNotifierProvider(create: (context) => SignupProvider()),
    ChangeNotifierProvider(create: (context) => SplashProvider()),
    ChangeNotifierProvider(create: (context) => LogoutProvider()),
    ChangeNotifierProvider(create: (context) => GetDocProvider()),
    ChangeNotifierProvider(create: (context) => ReportProvider()),
    ChangeNotifierProvider(create: (context) => ProfileProvider()),
    ChangeNotifierProvider(create: (context) => FeedBackProvider()),
    ChangeNotifierProvider(create: (context) => LanguageProvider()),
    ChangeNotifierProvider(create: (context) => SecurityProvider()),
    ChangeNotifierProvider(create: (context) => AddSplitProvider()),
    ChangeNotifierProvider(create: (context) => BiometricProvider()),
    ChangeNotifierProvider(create: (context) => AddBudgetProvider()),
    ChangeNotifierProvider(create: (context) => AddAccountProvider()),
    ChangeNotifierProvider(create: (context) => OnboardingProvider()),
    ChangeNotifierProvider(create: (context) => DeviceInfoProvider()),
    ChangeNotifierProvider(create: (context) => AppleSigninProvider()),
    ChangeNotifierProvider(create: (context) => SetFcmTokenProvider()),
    ChangeNotifierProvider(create: (context) => AddReminderProvider()),
    ChangeNotifierProvider(create: (context) => NotificationProvider()),
    ChangeNotifierProvider(create: (context) => BottomNavbarProvider()),
    ChangeNotifierProvider(create: (context) => GoogleSigninProvider()),
    ChangeNotifierProvider(create: (context) => AccountDetailProvider()),
    ChangeNotifierProvider(create: (context) => HomeAnimationProvider()),
    ChangeNotifierProvider(create: (context) => ResetPasswordProvider()),
    ChangeNotifierProvider(create: (context) => AddTransactionProvider()),
    ChangeNotifierProvider(create: (context) => AddContributionProvider()),
    ChangeNotifierProvider(create: (context) => WelcomeAnimationProvider()),
    ChangeNotifierProvider(create: (context) => SearchTransactionProvider()),
    ChangeNotifierProvider(create: (context) => CalenderDateSelectProvider()),
    ChangeNotifierProvider(create: (context) => NotificationSettingProvider()),
    ChangeNotifierProvider(create: (context) => DeleteAccountProvider()),

  ];
}
