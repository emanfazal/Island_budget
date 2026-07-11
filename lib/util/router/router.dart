import 'package:go_router/go_router.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/views/account_detail_view.dart';
import 'package:spender/features/add_account/presentation/views/add_account_view.dart';
import 'package:spender/features/add_account/presentation/views/all_accounts_view.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/presentation/views/add_budget_view.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/presentation/views/add_reminder_view.dart';
import 'package:spender/features/add_reminder/presentation/views/all_reminders_view.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/presentation/views/add_split_view.dart';
import 'package:spender/features/add_splits/presentation/views/split_detail_view.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/presentation/views/add_transaction_selection_view.dart';
import 'package:spender/features/add_transactions/presentation/views/add_transaction_view.dart';
import 'package:spender/features/add_transactions/presentation/views/search_transaction_view.dart';
import 'package:spender/features/add_transactions/presentation/views/transaction_detail_view.dart';
import 'package:spender/features/add_transactions/presentation/views/transaction_history.dart';
import 'package:spender/features/auth/presentation/views/auth_view.dart';
import 'package:spender/features/auth/presentation/views/reset_password_view.dart';
import 'package:spender/features/auth/presentation/views/welcome_view.dart';
import 'package:spender/features/bottomNavbar/presentation/views/bottom_nav_bar_view.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/presentation/views/add_contribution_view.dart';
import 'package:spender/features/goals/presentation/views/add_goal_view.dart';
import 'package:spender/features/goals/presentation/views/all_contributions_view.dart';
import 'package:spender/features/notifications/presentation/views/notification_view.dart';
import 'package:spender/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:spender/features/profile/presentation/views/about_spender_view.dart';
import 'package:spender/features/profile/presentation/views/about_us_view.dart';
import 'package:spender/features/profile/presentation/views/biometric_gate_view.dart';
import 'package:spender/features/profile/presentation/views/contact_us_view.dart';
import 'package:spender/features/profile/presentation/views/devices_view.dart';
import 'package:spender/features/profile/presentation/views/edit_profile_view.dart';
import 'package:spender/features/profile/presentation/views/language_slection_view.dart';
import 'package:spender/features/profile/presentation/views/notification_setting_view.dart';
import 'package:spender/features/profile/presentation/views/privacy_policy_view.dart';
import 'package:spender/features/profile/presentation/views/security_view.dart';
import 'package:spender/features/profile/presentation/views/send_feedback_view.dart';
import 'package:spender/features/profile/presentation/views/terms_congitions_view.dart';
import 'package:spender/features/profile/presentation/views/update_password_view.dart';
import 'package:spender/features/splash/presentation/views/splash_view.dart';
import 'package:spender/util/router/paths.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: RoutePaths.splash,
      builder: (context, state) => SplashView(),
    ),
    GoRoute(
      path: RoutePaths.onboarding,
      builder: (context, state) => OnboardingView(),
    ),
    GoRoute(
      path: RoutePaths.welcome,
      builder: (context, state) => WelcomeView(),
    ),
    GoRoute(
      path: RoutePaths.auth,
      builder: (context, state) => AuthView(),
    ),
    GoRoute(
      path: RoutePaths.resetPassword,
      builder: (context, state) => ResetPasswordView(),
    ),
    GoRoute(
      path: RoutePaths.bottomNavbar,
      builder: (context, state) => BottomNavBarView(),
    ),
    GoRoute(
      path: RoutePaths.editProfile,
      builder: (context, state) => EditProfileView(),
    ),
    GoRoute(
      path: RoutePaths.addTransactions,
      builder: (context, state) => AddTransactionView(
        transaction: state.extra as TransactionModel?,
      ),
    ),
    GoRoute(
      path: RoutePaths.addTransactionSelection,
      builder: (context, state) => AddTransactionSelectionView(),
    ),
    GoRoute(
      path: RoutePaths.addAccount,
      builder: (context, state) => AddAccountView(
        account: state.extra as AccountModel?,
      ),
    ),
    GoRoute(
      path: RoutePaths.addReminder,
      builder: (context, state) => AddReminderView(
        reminder: state.extra as ReminderModel?,
      ),
    ),
    GoRoute(
      path: RoutePaths.addSplit,
      builder: (context, state) => AddSplitView(
        split: state.extra as SplitGroupModel?,
      ),
    ),
    GoRoute(
      path: RoutePaths.addBudget,
      builder: (context, state) => AddBudgetView(
        budgetModel: state.extra as BudgetModel?,
      ),
    ),
    GoRoute(
      path: RoutePaths.accountDetail,
      builder: (context, state) => AccountDetailView(
        account: state.extra as AccountModel,
      ),
    ),
    GoRoute(
      path: RoutePaths.notification,
      builder: (context, state) => NotificationView(),
    ),
    GoRoute(
      path: RoutePaths.notificationSetting,
      builder: (context, state) => NotificationSettingView(),
    ),
    GoRoute(
      path: RoutePaths.splitDetail,
      builder: (context, state) => SplitDetailView(
        splitGroup: state.extra as SplitGroupModel,
      ),
    ),
    GoRoute(
      path: RoutePaths.aboutSpender,
      builder: (context, state) => AboutSpenderView(),
    ),
    GoRoute(
      path: RoutePaths.aboutUs,
      builder: (context, state) => AboutUsView(),
    ),
    GoRoute(
      path: RoutePaths.privacyPolicy,
      builder: (context, state) => PrivacyPolicyView(),
    ),
    GoRoute(
      path: RoutePaths.termsAndConditions,
      builder: (context, state) => TermsAndConditionsView(),
    ),
    GoRoute(
      path: RoutePaths.contactUs,
      builder: (context, state) => ContactUsView(),
    ),
    GoRoute(
      path: RoutePaths.sendFeedback,
      builder: (context, state) => SendFeedbackView(),
    ),
    GoRoute(
      path: RoutePaths.security,
      builder: (context, state) => SecurityView(),
    ),
    GoRoute(
      path: RoutePaths.biometric,
      builder: (context, state) => BiometricGateView(),
    ),
    GoRoute(
      path: RoutePaths.updatePassword,
      builder: (context, state) => UpdatePasswordView(),
    ),
    GoRoute(
      path: RoutePaths.searchTransaction,
      builder: (context, state) => SearchTransactionView(),
    ),
    GoRoute(
      path: RoutePaths.devices,
      builder: (context, state) => DevicesView(),
    ),
    GoRoute(
      path: RoutePaths.allAccounts,
      builder: (context, state) => AllAccountsView(),
    ),
    GoRoute(
      path: RoutePaths.allReminders,
      builder: (context, state) => AllRemindersView(),
    ),
    GoRoute(
      path: RoutePaths.transactionDetail,
      builder: (context, state) => TransactionDetailView(
        transaction: state.extra as TransactionModel,
      ),
    ),
    GoRoute(
      path: RoutePaths.addGoal,
      builder: (context, state) => AddGoalView(
        goal: state.extra as GoalModel?,
      ),
    ),
    GoRoute(
      path: RoutePaths.addContribution,
      builder: (context, state) => AddContributionView(
        goal: state.extra as GoalModel,
      ),
    ),
    GoRoute(
      path: RoutePaths.allContribution,
      builder: (context, state) => AllContributionsView(
        goalId: state.extra as String,
      ),
    ),
    GoRoute(
      path: RoutePaths.transactionHistoryScreen,
      builder: (context, state) => TransactionHistoryScreen(
      ),
    ),
    GoRoute(
      path: RoutePaths.languageSelectionView,
      builder: (context, state) => LanguageSelectionView(
      ),
    ),
  ],
);
