// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:logger/logger.dart' as _i3;

import '../../features/add_account/data/repository/add_account_repository_imp.dart'
    as _i33;
import '../../features/add_account/data/source/remote/add_account_remote_datasource_imp.dart'
    as _i31;
import '../../features/add_account/domain/data/add_account_remote_datasource.dart'
    as _i30;
import '../../features/add_account/domain/repository/add_account_repository.dart'
    as _i32;
import '../../features/add_account/domain/usecases/add_account.dart' as _i34;
import '../../features/add_account/domain/usecases/delete_account.dart' as _i59;
import '../../features/add_account/domain/usecases/get_accounts.dart' as _i64;
import '../../features/add_account/domain/usecases/update_account.dart' as _i91;
import '../../features/add_budget/data/repository/add_budget_repository_imp.dart'
    as _i38;
import '../../features/add_budget/data/source/remote/add_budget_remote_datasource_imp.dart'
    as _i36;
import '../../features/add_budget/domain/data/add_budget_remote_datasource.dart'
    as _i35;
import '../../features/add_budget/domain/repository/add_budget_repository.dart'
    as _i37;
import '../../features/add_budget/domain/usecases/add_budget.dart' as _i39;
import '../../features/add_budget/domain/usecases/get_budgets.dart' as _i65;
import '../../features/add_reminder/data/repository/add_reminder_repository_imp.dart'
    as _i43;
import '../../features/add_reminder/data/source/remote/add_reminder_remote_datasource_imp.dart'
    as _i41;
import '../../features/add_reminder/domain/data/add_reminder_remote_datasource.dart'
    as _i40;
import '../../features/add_reminder/domain/repository/add_reminder_repository.dart'
    as _i42;
import '../../features/add_reminder/domain/usecases/add_reminder.dart' as _i44;
import '../../features/add_reminder/domain/usecases/delete_reminder.dart'
    as _i61;
import '../../features/add_reminder/domain/usecases/get_reminders.dart' as _i72;
import '../../features/add_reminder/domain/usecases/update_reminder.dart'
    as _i93;
import '../../features/add_splits/data/repository/add_splits_repository_imp.dart'
    as _i48;
import '../../features/add_splits/data/source/remote/add_splits_remote_datasource_imp.dart'
    as _i46;
import '../../features/add_splits/domain/data/add_splits_remote_datasource.dart'
    as _i45;
import '../../features/add_splits/domain/repository/add_splits_repository.dart'
    as _i47;
import '../../features/add_splits/domain/usecases/add_split.dart' as _i98;
import '../../features/add_splits/domain/usecases/delete_split.dart' as _i62;
import '../../features/add_splits/domain/usecases/get_splits.dart' as _i73;
import '../../features/add_splits/domain/usecases/update_split.dart' as _i94;
import '../../features/add_transactions/data/repository/add_transactions_repository_imp.dart'
    as _i52;
import '../../features/add_transactions/data/source/remote/add_transactions_remote_datasource_imp.dart'
    as _i50;
import '../../features/add_transactions/domain/data/add_transactions_remote_datasource.dart'
    as _i49;
import '../../features/add_transactions/domain/repository/add_transactions_repository.dart'
    as _i51;
import '../../features/add_transactions/domain/usecases/add_transaction.dart'
    as _i99;
import '../../features/add_transactions/domain/usecases/delete_transaction.dart'
    as _i63;
import '../../features/add_transactions/domain/usecases/get_transaction.dart'
    as _i75;
import '../../features/add_transactions/domain/usecases/update_transaction.dart'
    as _i95;
import '../../features/auth/data/repository/auth_repository_imp.dart' as _i56;
import '../../features/auth/data/source/remote/auth_remote_datasource_imp.dart'
    as _i54;
import '../../features/auth/domain/data/auth_remote_datasource.dart' as _i53;
import '../../features/auth/domain/repository/auth_repository.dart' as _i55;
import '../../features/auth/domain/usecases/apple_signin.dart' as _i100;
import '../../features/auth/domain/usecases/check_deleted_account.dart' as _i57;
import '../../features/auth/domain/usecases/google_signin.dart' as _i80;
import '../../features/auth/domain/usecases/reset_password.dart' as _i86;
import '../../features/auth/domain/usecases/signin.dart' as _i89;
import '../../features/auth/domain/usecases/signup.dart' as _i90;
import '../../features/goals/data/repository/goals_repository_imp.dart' as _i79;
import '../../features/goals/data/source/remote/goals_remote_datasource_imp.dart'
    as _i77;
import '../../features/goals/domain/data/goals_remote_datasource.dart' as _i76;
import '../../features/goals/domain/repository/goals_repository.dart' as _i78;
import '../../features/goals/domain/usecases/add_contribution.dart' as _i96;
import '../../features/goals/domain/usecases/add_goal.dart' as _i97;
import '../../features/goals/domain/usecases/delete_contribution.dart' as _i101;
import '../../features/goals/domain/usecases/delete_goal.dart' as _i102;
import '../../features/goals/domain/usecases/get_contributions.dart' as _i103;
import '../../features/goals/domain/usecases/get_goals.dart' as _i104;
import '../../features/goals/domain/usecases/update_goal.dart' as _i92;
import '../../features/notifications/data/repository/notifications_repository_imp.dart'
    as _i10;
import '../../features/notifications/data/source/remote/notifications_remote_datasource_imp.dart'
    as _i8;
import '../../features/notifications/domain/data/notifications_remote_datasource.dart'
    as _i7;
import '../../features/notifications/domain/repository/notifications_repository.dart'
    as _i9;
import '../../features/notifications/domain/usecases/get_notofications.dart'
    as _i71;
import '../../features/onboarding/data/repository/onboarding_repository_imp.dart'
    as _i85;
import '../../features/onboarding/data/source/local/onboarding_local_datasource_imp.dart'
    as _i83;
import '../../features/onboarding/domain/data/onboarding_local_datasource.dart'
    as _i82;
import '../../features/onboarding/domain/repository/onboarding_repository.dart'
    as _i84;
import '../../features/onboarding/domain/usecases/get_onboarding.dart' as _i105;
import '../../features/onboarding/domain/usecases/set_onboarding.dart' as _i88;
import '../../features/profile/data/repository/profile_repository_imp.dart'
    as _i18;
import '../../features/profile/data/source/local/profile_local_datasource_imp.dart'
    as _i14;
import '../../features/profile/data/source/remote/profile_remote_datasource_imp.dart'
    as _i16;
import '../../features/profile/domain/data/profile_local_datasource.dart'
    as _i13;
import '../../features/profile/domain/data/profile_remote_datasource.dart'
    as _i15;
import '../../features/profile/domain/repository/profile_repository.dart'
    as _i17;
import '../../features/profile/domain/usecases/current_user.dart' as _i58;
import '../../features/profile/domain/usecases/delete_device.dart' as _i60;
import '../../features/profile/domain/usecases/get_devices.dart' as _i66;
import '../../features/profile/domain/usecases/get_doc.dart' as _i67;
import '../../features/profile/domain/usecases/get_ios_devices.dart' as _i68;
import '../../features/profile/domain/usecases/get_language.dart' as _i69;
import '../../features/profile/domain/usecases/get_notification_setting.dart'
    as _i70;
import '../../features/profile/domain/usecases/logout.dart' as _i81;
import '../../features/profile/domain/usecases/save_device.dart' as _i19;
import '../../features/profile/domain/usecases/save_ios_device.dart' as _i20;
import '../../features/profile/domain/usecases/send_feedback.dart' as _i21;
import '../../features/profile/domain/usecases/set_language.dart' as _i22;
import '../../features/profile/domain/usecases/set_notification_setting.dart'
    as _i23;
import '../../features/profile/domain/usecases/update_password.dart' as _i28;
import '../../features/profile/domain/usecases/update_profile.dart' as _i29;
import '../../features/theme/data/repository/theme_repository_imp.dart' as _i27;
import '../../features/theme/data/source/local/theme_local_datasource_imp.dart'
    as _i25;
import '../../features/theme/domain/data/theme_local_datasource.dart' as _i24;
import '../../features/theme/domain/repository/theme_repository.dart' as _i26;
import '../../features/theme/domain/usecases/get_theme.dart' as _i74;
import '../../features/theme/domain/usecases/save_theme.dart' as _i87;
import '../../helpers/network_call_helper/firebase_call_helper_impl.dart'
    as _i6;
import '../../helpers/network_call_helper/network_call_helper.dart' as _i5;
import '../../helpers/persistence/persistence_helper.dart' as _i11;
import '../../helpers/persistence/persistence_helper_imp.dart' as _i12;
import 'di.dart' as _i4;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i3.Logger>(() => _i4.LoggerImp());
    gh.lazySingleton<_i5.NetworkCallHelper>(
        () => _i6.FirebaseHelperImpl(logger: gh<_i3.Logger>()));
    gh.lazySingleton<_i7.NotificationsRemoteDataSource>(
        () => _i8.NotificationsRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i9.NotificationsRepository>(() =>
        _i10.NotificationsRepositoryImp(
            notificationsRemoteDataSource:
                gh<_i7.NotificationsRemoteDataSource>()));
    gh.singleton<_i11.PersistenceHelper>(() => _i12.PersistenceHelperImpl());
    gh.lazySingleton<_i13.ProfileLocalDataSource>(
        () => _i14.ProfileLocalDataSourceImp(
              logger: gh<_i3.Logger>(),
              persistenceHelper: gh<_i11.PersistenceHelper>(),
            ));
    gh.lazySingleton<_i15.ProfileRemoteDataSource>(
        () => _i16.ProfileRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i17.ProfileRepository>(() => _i18.ProfileRepositoryImp(
          profileLocalDataSource: gh<_i13.ProfileLocalDataSource>(),
          profileRemoteDataSource: gh<_i15.ProfileRemoteDataSource>(),
        ));
    gh.lazySingleton<_i19.SaveDeviceUsecase>(() => _i19.SaveDeviceUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i20.SaveIosDeviceUsecase>(() => _i20.SaveIosDeviceUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i21.SendFeedbackUsecase>(() => _i21.SendFeedbackUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i22.SetLanguageUsecase>(() => _i22.SetLanguageUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i23.SetNotificationSettingUsecase>(() =>
        _i23.SetNotificationSettingUsecase(
            profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i24.ThemeLocalDataSource>(
        () => _i25.ThemeLocalDataSourceImp(
              logger: gh<_i3.Logger>(),
              persistenceHelper: gh<_i11.PersistenceHelper>(),
            ));
    gh.lazySingleton<_i26.ThemeRepository>(() => _i27.ThemeRepositoryImp(
        themeLocalDataSource: gh<_i24.ThemeLocalDataSource>()));
    gh.lazySingleton<_i28.UpdatePasswordUsecase>(() =>
        _i28.UpdatePasswordUsecase(
            profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i29.UpdateProfileUsecase>(() => _i29.UpdateProfileUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i30.AddAccountRemoteDataSource>(
        () => _i31.AddAccountRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i32.AddAccountRepository>(() =>
        _i33.AddAccountRepositoryImp(
            addAccountRemoteDataSource: gh<_i30.AddAccountRemoteDataSource>()));
    gh.lazySingleton<_i34.AddAccountUsecase>(() => _i34.AddAccountUsecase(
        addAccountRepository: gh<_i32.AddAccountRepository>()));
    gh.lazySingleton<_i35.AddBudgetRemoteDataSource>(
        () => _i36.AddBudgetRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i37.AddBudgetRepository>(() =>
        _i38.AddBudgetRepositoryImp(
            addBudgetRemoteDataSource: gh<_i35.AddBudgetRemoteDataSource>()));
    gh.lazySingleton<_i39.AddBudgetUsecase>(() => _i39.AddBudgetUsecase(
        addBudgetRepository: gh<_i37.AddBudgetRepository>()));
    gh.lazySingleton<_i40.AddReminderRemoteDataSource>(
        () => _i41.AddReminderRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i42.AddReminderRepository>(() =>
        _i43.AddReminderRepositoryImp(
            addReminderRemoteDataSource:
                gh<_i40.AddReminderRemoteDataSource>()));
    gh.lazySingleton<_i44.AddReminderUsecase>(() => _i44.AddReminderUsecase(
        addReminderRepository: gh<_i42.AddReminderRepository>()));
    gh.lazySingleton<_i45.AddSplitsRemoteDataSource>(
        () => _i46.AddSplitsRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i47.AddSplitsRepository>(() =>
        _i48.AddSplitsRepositoryImp(
            addSplitsRemoteDataSource: gh<_i45.AddSplitsRemoteDataSource>()));
    gh.lazySingleton<_i49.AddTransactionsRemoteDataSource>(
        () => _i50.AddTransactionsRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i51.AddTransactionsRepository>(() =>
        _i52.AddTransactionsRepositoryImp(
            addTransactionsRemoteDataSource:
                gh<_i49.AddTransactionsRemoteDataSource>()));
    gh.lazySingleton<_i53.AuthRemoteDataSource>(
        () => _i54.AuthRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i55.AuthRepository>(() => _i56.AuthRepositoryImp(
        authRemoteDataSource: gh<_i53.AuthRemoteDataSource>()));
    gh.lazySingleton<_i57.CheckDeletedAccountUsecase>(() =>
        _i57.CheckDeletedAccountUsecase(
            authRepository: gh<_i55.AuthRepository>()));
    gh.lazySingleton<_i58.CurrentUserUsecase>(() => _i58.CurrentUserUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i59.DeleteAccountUsecase>(() => _i59.DeleteAccountUsecase(
        addAccountRepository: gh<_i32.AddAccountRepository>()));
    gh.lazySingleton<_i60.DeleteDeviceUsecase>(() => _i60.DeleteDeviceUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i61.DeleteReminderUsecase>(() =>
        _i61.DeleteReminderUsecase(
            addReminderRepository: gh<_i42.AddReminderRepository>()));
    gh.lazySingleton<_i62.DeleteSplitUsecase>(() => _i62.DeleteSplitUsecase(
        addSplitsRepository: gh<_i47.AddSplitsRepository>()));
    gh.lazySingleton<_i63.DeleteTransactionUsecase>(() =>
        _i63.DeleteTransactionUsecase(
            addTransactionsRepository: gh<_i51.AddTransactionsRepository>()));
    gh.lazySingleton<_i64.GetAccountsUsecase>(() => _i64.GetAccountsUsecase(
        addAccountRepository: gh<_i32.AddAccountRepository>()));
    gh.lazySingleton<_i65.GetBudgetsUsecase>(() => _i65.GetBudgetsUsecase(
        addBudgetRepository: gh<_i37.AddBudgetRepository>()));
    gh.lazySingleton<_i66.GetDevicesUsecase>(() => _i66.GetDevicesUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i67.GetDocUsecase>(() =>
        _i67.GetDocUsecase(profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i68.GetIosDevicesUsecase>(() => _i68.GetIosDevicesUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i69.GetLanguageUsecase>(() => _i69.GetLanguageUsecase(
        profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i70.GetNotificationSettingUsecase>(() =>
        _i70.GetNotificationSettingUsecase(
            profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i71.GetNotoficationsUsecase>(() =>
        _i71.GetNotoficationsUsecase(
            notificationsRepository: gh<_i9.NotificationsRepository>()));
    gh.lazySingleton<_i72.GetRemindersUsecase>(() => _i72.GetRemindersUsecase(
        addReminderRepository: gh<_i42.AddReminderRepository>()));
    gh.lazySingleton<_i73.GetSplitsUsecase>(() => _i73.GetSplitsUsecase(
        addSplitsRepository: gh<_i47.AddSplitsRepository>()));
    gh.lazySingleton<_i74.GetThemeUsecase>(() =>
        _i74.GetThemeUsecase(themeRepository: gh<_i26.ThemeRepository>()));
    gh.lazySingleton<_i75.GetTransactionUsecase>(() =>
        _i75.GetTransactionUsecase(
            addTransactionsRepository: gh<_i51.AddTransactionsRepository>()));
    gh.lazySingleton<_i76.GoalsRemoteDataSource>(
        () => _i77.GoalsRemoteDataSourceImp(
              logger: gh<_i3.Logger>(),
              networkCallHelper: gh<_i5.NetworkCallHelper>(),
            ));
    gh.lazySingleton<_i78.GoalsRepository>(() => _i79.GoalsRepositoryImp(
        goalsRemoteDataSource: gh<_i76.GoalsRemoteDataSource>()));
    gh.lazySingleton<_i80.GoogleSigninUsecase>(() =>
        _i80.GoogleSigninUsecase(authRepository: gh<_i55.AuthRepository>()));
    gh.lazySingleton<_i81.LogoutUsecase>(() =>
        _i81.LogoutUsecase(profileRepository: gh<_i17.ProfileRepository>()));
    gh.lazySingleton<_i82.OnboardingLocalDataSource>(
        () => _i83.OnboardingLocalDataSourceImp(
              logger: gh<_i3.Logger>(),
              persistenceHelper: gh<_i11.PersistenceHelper>(),
            ));
    gh.lazySingleton<_i84.OnboardingRepository>(() =>
        _i85.OnboardingRepositoryImp(
            onboardingLocalDataSource: gh<_i82.OnboardingLocalDataSource>()));
    gh.lazySingleton<_i86.ResetPasswordUsecase>(() =>
        _i86.ResetPasswordUsecase(authRepository: gh<_i55.AuthRepository>()));
    gh.lazySingleton<_i87.SaveThemeUsecase>(() =>
        _i87.SaveThemeUsecase(themeRepository: gh<_i26.ThemeRepository>()));
    gh.lazySingleton<_i88.SetOnboardingUsecase>(() => _i88.SetOnboardingUsecase(
        onboardingRepository: gh<_i84.OnboardingRepository>()));
    gh.lazySingleton<_i89.SigninUsecase>(
        () => _i89.SigninUsecase(authRepository: gh<_i55.AuthRepository>()));
    gh.lazySingleton<_i90.SignupUsecase>(
        () => _i90.SignupUsecase(authRepository: gh<_i55.AuthRepository>()));
    gh.lazySingleton<_i91.UpdateAccountUsecase>(() => _i91.UpdateAccountUsecase(
        addAccountRepository: gh<_i32.AddAccountRepository>()));
    gh.lazySingleton<_i92.UpdateGoalUsecase>(() =>
        _i92.UpdateGoalUsecase(goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i93.UpdateReminderUsecase>(() =>
        _i93.UpdateReminderUsecase(
            addReminderRepository: gh<_i42.AddReminderRepository>()));
    gh.lazySingleton<_i94.UpdateSplitUsecase>(() => _i94.UpdateSplitUsecase(
        addSplitsRepository: gh<_i47.AddSplitsRepository>()));
    gh.lazySingleton<_i95.UpdateTransactionUsecase>(() =>
        _i95.UpdateTransactionUsecase(
            addTransactionsRepository: gh<_i51.AddTransactionsRepository>()));
    gh.lazySingleton<_i96.AddContributionUsecase>(() =>
        _i96.AddContributionUsecase(
            goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i97.AddGoalUsecase>(
        () => _i97.AddGoalUsecase(goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i98.AddSplitUsecase>(() => _i98.AddSplitUsecase(
        addSplitsRepository: gh<_i47.AddSplitsRepository>()));
    gh.lazySingleton<_i99.AddTransactionUsecase>(() =>
        _i99.AddTransactionUsecase(
            addTransactionsRepository: gh<_i51.AddTransactionsRepository>()));
    gh.lazySingleton<_i100.AppleSigninUsecase>(() =>
        _i100.AppleSigninUsecase(authRepository: gh<_i55.AuthRepository>()));
    gh.lazySingleton<_i101.DeleteContributionUsecase>(() =>
        _i101.DeleteContributionUsecase(
            goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i102.DeleteGoalUsecase>(() =>
        _i102.DeleteGoalUsecase(goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i103.GetContributionsUsecase>(() =>
        _i103.GetContributionsUsecase(
            goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i104.GetGoalsUsecase>(() =>
        _i104.GetGoalsUsecase(goalsRepository: gh<_i78.GoalsRepository>()));
    gh.lazySingleton<_i105.GetOnboardingUsecase>(() =>
        _i105.GetOnboardingUsecase(
            onboardingRepository: gh<_i84.OnboardingRepository>()));
    return this;
  }
}
