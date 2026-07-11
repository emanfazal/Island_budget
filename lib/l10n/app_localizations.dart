import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @aboutIslandBudget.
  ///
  /// In en, this message translates to:
  /// **'About Island Budget'**
  String get aboutIslandBudget;

  /// No description provided for @aboutSpender.
  ///
  /// In en, this message translates to:
  /// **'About Spender'**
  String get aboutSpender;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get aboutUs;

  /// No description provided for @aborted.
  ///
  /// In en, this message translates to:
  /// **'Operation was aborted.'**
  String get aborted;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;
  String get accountDeletedDescription;

  /// No description provided for @accountAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account Added successfully'**
  String get accountAddedSuccessfully;

  /// No description provided for @accountAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Resource already exists.'**
  String get accountAlreadyExists;

  /// No description provided for @accountDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have deleted the account.'**
  String get accountDeletedMessage;

  /// No description provided for @accountDevices.
  ///
  /// In en, this message translates to:
  /// **'Account Devices'**
  String get accountDevices;

  /// No description provided for @accountExistsWithDifferentCredential.
  ///
  /// In en, this message translates to:
  /// **'Account exists with a different credential.'**
  String get accountExistsWithDifferentCredential;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get accountNumber;

  /// No description provided for @accountNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Account number is required'**
  String get accountNumberRequired;

  /// No description provided for @accountSummary.
  ///
  /// In en, this message translates to:
  /// **'Account Summary'**
  String get accountSummary;

  /// No description provided for @accountUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account Updated successfully'**
  String get accountUpdatedSuccessfully;

  /// No description provided for @accountDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer: Accounts added here are for personal organization only. They are not connected to real banks or financial institutions.'**
  String get accountDisclaimer;

  /// No description provided for @accounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accounts;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @activeOrder.
  ///
  /// In en, this message translates to:
  /// **'You already have an active order.'**
  String get activeOrder;

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get addAccount;

  /// No description provided for @addAccountDetails.
  ///
  /// In en, this message translates to:
  /// **'Add Account Details'**
  String get addAccountDetails;

  /// No description provided for @addAmount.
  ///
  /// In en, this message translates to:
  /// **'Add Amount'**
  String get addAmount;

  /// No description provided for @addBudget.
  ///
  /// In en, this message translates to:
  /// **'Add Budget'**
  String get addBudget;

  /// No description provided for @addBudgetCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Budget Category'**
  String get addBudgetCategory;

  /// No description provided for @addCategoryBudget.
  ///
  /// In en, this message translates to:
  /// **'Please add a category budget for each category'**
  String get addCategoryBudget;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get addExpense;

  /// No description provided for @addIncome.
  ///
  /// In en, this message translates to:
  /// **'Add Income'**
  String get addIncome;

  /// No description provided for @addingAccount.
  ///
  /// In en, this message translates to:
  /// **'Adding Account..'**
  String get addingAccount;

  /// No description provided for @addingBudget.
  ///
  /// In en, this message translates to:
  /// **'Adding budget..'**
  String get addingBudget;

  /// No description provided for @addingReminder.
  ///
  /// In en, this message translates to:
  /// **'Adding Reminder..'**
  String get addingReminder;

  /// No description provided for @addingSplit.
  ///
  /// In en, this message translates to:
  /// **'Adding split..'**
  String get addingSplit;

  /// No description provided for @addingTransaction.
  ///
  /// In en, this message translates to:
  /// **'Adding Transaction..'**
  String get addingTransaction;

  /// No description provided for @addNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Add New Account'**
  String get addNewAccount;

  /// No description provided for @addNewCategory.
  ///
  /// In en, this message translates to:
  /// **'Add new category'**
  String get addNewCategory;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add Note'**
  String get addNote;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add Reminder'**
  String get addReminder;

  /// No description provided for @addSplitGroup.
  ///
  /// In en, this message translates to:
  /// **'Create Split Group'**
  String get addSplitGroup;

  /// No description provided for @addTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get addTransaction;

  /// No description provided for @ago.
  ///
  /// In en, this message translates to:
  /// **'ago'**
  String get ago;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @allAccounts.
  ///
  /// In en, this message translates to:
  /// **'All Accounts'**
  String get allAccounts;

  /// No description provided for @allCategoriesAdded.
  ///
  /// In en, this message translates to:
  /// **'All categories added'**
  String get allCategoriesAdded;

  /// No description provided for @allCategoriesAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have already added all available budget categories'**
  String get allCategoriesAddedMessage;

  /// No description provided for @allReminders.
  ///
  /// In en, this message translates to:
  /// **'All Reminders'**
  String get allReminders;

  /// No description provided for @allTransactions.
  ///
  /// In en, this message translates to:
  /// **'All Transactions'**
  String get allTransactions;

  /// No description provided for @alreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Resource already exists.'**
  String get alreadyExists;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @andAccept.
  ///
  /// In en, this message translates to:
  /// **'and accept'**
  String get andAccept;

  /// No description provided for @androidDevices.
  ///
  /// In en, this message translates to:
  /// **'Android Devices'**
  String get androidDevices;

  /// No description provided for @androidVersion.
  ///
  /// In en, this message translates to:
  /// **'Android Version'**
  String get androidVersion;

  /// No description provided for @appleDevices.
  ///
  /// In en, this message translates to:
  /// **'Apple Devices'**
  String get appleDevices;

  /// No description provided for @appleSignInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in was cancelled.'**
  String get appleSignInCancelled;

  /// No description provided for @appleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in failed.'**
  String get appleSignInFailed;

  /// No description provided for @appleSignInInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'Invalid response from Apple sign-in.'**
  String get appleSignInInvalidResponse;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @authenticate.
  ///
  /// In en, this message translates to:
  /// **'Authenticate'**
  String get authenticate;

  /// No description provided for @authenticateToContinue.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to continue'**
  String get authenticateToContinue;

  /// No description provided for @autoCalculateSplit.
  ///
  /// In en, this message translates to:
  /// **'Auto-calculate split'**
  String get autoCalculateSplit;

  /// No description provided for @availableCategories.
  ///
  /// In en, this message translates to:
  /// **'Available Categories'**
  String get availableCategories;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @biometricAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Biometric Authentication'**
  String get biometricAuthentication;

  /// No description provided for @biometricDescription.
  ///
  /// In en, this message translates to:
  /// **'Use your device\'s biometric for a quick and secure login'**
  String get biometricDescription;

  /// No description provided for @biometricUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Biometric updated successfully.'**
  String get biometricUpdatedSuccessfully;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get birthDate;

  /// No description provided for @birthDateFuture.
  ///
  /// In en, this message translates to:
  /// **'Birth date cannot be in the future'**
  String get birthDateFuture;

  /// No description provided for @birthDateInvalidFormat.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid date (DD/MM/YYYY)'**
  String get birthDateInvalidFormat;

  /// No description provided for @birthDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your birth date'**
  String get birthDateRequired;

  /// No description provided for @birthYearInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid birth year'**
  String get birthYearInvalid;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @bucketNotFound.
  ///
  /// In en, this message translates to:
  /// **'Storage bucket not found.'**
  String get bucketNotFound;

  /// No description provided for @budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budget;

  /// No description provided for @budgetAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Budget Added successfully'**
  String get budgetAddedSuccessfully;

  /// No description provided for @budgetBenefitMessage.
  ///
  /// In en, this message translates to:
  /// **'Setting a budget reduces \nexpenditures about 10%\non an average.'**
  String get budgetBenefitMessage;

  /// No description provided for @budgetPlanner.
  ///
  /// In en, this message translates to:
  /// **'Budget Planner'**
  String get budgetPlanner;

  /// No description provided for @budgetSaved.
  ///
  /// In en, this message translates to:
  /// **'Budget Saved'**
  String get budgetSaved;

  /// No description provided for @budgetUsage.
  ///
  /// In en, this message translates to:
  /// **'Budget Usage'**
  String get budgetUsage;

  /// No description provided for @businessHours.
  ///
  /// In en, this message translates to:
  /// **'Business Hours'**
  String get businessHours;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @canceled.
  ///
  /// In en, this message translates to:
  /// **'Operation was canceled.'**
  String get canceled;

  /// No description provided for @captchaCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Captcha check failed.'**
  String get captchaCheckFailed;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @categoryWiseBudget.
  ///
  /// In en, this message translates to:
  /// **'Category Wise Budget'**
  String get categoryWiseBudget;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @changePasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Update your current password to ensure your account remains secure'**
  String get changePasswordDescription;

  /// No description provided for @changingPassword.
  ///
  /// In en, this message translates to:
  /// **'changing password'**
  String get changingPassword;

  /// No description provided for @checkingSecurity.
  ///
  /// In en, this message translates to:
  /// **'Checking security...'**
  String get checkingSecurity;

  /// No description provided for @chooseAccountCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose Account Category'**
  String get chooseAccountCategory;

  /// No description provided for @chooseAccountType.
  ///
  /// In en, this message translates to:
  /// **'Choose Account Type'**
  String get chooseAccountType;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose Date'**
  String get chooseDate;

  /// No description provided for @chooseImageSource.
  ///
  /// In en, this message translates to:
  /// **'Choose where to pick your image from.'**
  String get chooseImageSource;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDelete;

  /// No description provided for @confirmDeleteDevice.
  ///
  /// In en, this message translates to:
  /// **'Confirm delete device'**
  String get confirmDeleteDevice;

  /// No description provided for @confirmDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this item?'**
  String get confirmDeleteMessage;

  /// No description provided for @confirmLogout.
  ///
  /// In en, this message translates to:
  /// **'Confirm Logout'**
  String get confirmLogout;

  /// No description provided for @confirmLogoutAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Confirm Logout from all devices'**
  String get confirmLogoutAllDevices;

  /// No description provided for @connectDeviceMessage.
  ///
  /// In en, this message translates to:
  /// **'Connect a device to get started'**
  String get connectDeviceMessage;

  /// No description provided for @consentProcessing.
  ///
  /// In en, this message translates to:
  /// **'I give my consent to the processing my'**
  String get consentProcessing;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link'**
  String get couldNotOpenLink;

  /// No description provided for @createSplitGroup.
  ///
  /// In en, this message translates to:
  /// **'Create split group'**
  String get createSplitGroup;

  /// No description provided for @credentialAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'This credential is already associated with another account.'**
  String get credentialAlreadyInUse;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @dataAvailable.
  ///
  /// In en, this message translates to:
  /// **'data available'**
  String get dataAvailable;

  /// No description provided for @dataLoss.
  ///
  /// In en, this message translates to:
  /// **'Data loss occurred.'**
  String get dataLoss;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @dateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid date'**
  String get dateInvalid;

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'Day Streak'**
  String get dayStreak;

  /// No description provided for @deadlineExceeded.
  ///
  /// In en, this message translates to:
  /// **'Operation timed out.'**
  String get deadlineExceeded;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this account? This will also delete all transactions related to this account'**
  String get deleteAccountConfirmation;

  /// No description provided for @deleteDevice.
  ///
  /// In en, this message translates to:
  /// **'Delete Device'**
  String get deleteDevice;

  /// No description provided for @deleteDeviceConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this device?'**
  String get deleteDeviceConfirmation;

  /// No description provided for @deleteReminder.
  ///
  /// In en, this message translates to:
  /// **'Delete reminder'**
  String get deleteReminder;

  /// No description provided for @deleteReminderConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this reminder?'**
  String get deleteReminderConfirmation;

  /// No description provided for @deleteSplit.
  ///
  /// In en, this message translates to:
  /// **'Delete split'**
  String get deleteSplit;

  /// No description provided for @deleteSplitConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this split?'**
  String get deleteSplitConfirmation;

  /// No description provided for @deleteTransaction.
  ///
  /// In en, this message translates to:
  /// **'Delete Transaction'**
  String get deleteTransaction;

  /// No description provided for @deleteTransactionConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this transaction?'**
  String get deleteTransactionConfirmation;

  /// No description provided for @deviceDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have been deleted device.'**
  String get deviceDeletedMessage;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @duesAndReminders.
  ///
  /// In en, this message translates to:
  /// **'Dues & Reminders'**
  String get duesAndReminders;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editBudget.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget'**
  String get editBudget;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'This email address is already in use.'**
  String get emailAlreadyInUse;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Amount'**
  String get enterAmount;

  /// No description provided for @enterNickname.
  ///
  /// In en, this message translates to:
  /// **'Enter nickname'**
  String get enterNickname;

  /// No description provided for @enterPinPattern.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN/Pattern'**
  String get enterPinPattern;

  /// No description provided for @enterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get enterValidAmount;

  /// No description provided for @entertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get entertainment;

  /// No description provided for @errorDeletingDocument.
  ///
  /// In en, this message translates to:
  /// **'Error deleting document.'**
  String get errorDeletingDocument;

  /// No description provided for @errorDeletingFile.
  ///
  /// In en, this message translates to:
  /// **'Error deleting file.'**
  String get errorDeletingFile;

  /// No description provided for @errorDeletingUser.
  ///
  /// In en, this message translates to:
  /// **'Error deleting user account.'**
  String get errorDeletingUser;

  /// No description provided for @errorGettingDocument.
  ///
  /// In en, this message translates to:
  /// **'Error retrieving document from Firestore.'**
  String get errorGettingDocument;

  /// No description provided for @errorLinkingPhone.
  ///
  /// In en, this message translates to:
  /// **'Error linking phone number to account.'**
  String get errorLinkingPhone;

  /// No description provided for @errorLogin.
  ///
  /// In en, this message translates to:
  /// **'Error logging in user.'**
  String get errorLogin;

  /// No description provided for @errorQueryingDocuments.
  ///
  /// In en, this message translates to:
  /// **'Error querying documents.'**
  String get errorQueryingDocuments;

  /// No description provided for @errorSendingOtp.
  ///
  /// In en, this message translates to:
  /// **'Error sending OTP.'**
  String get errorSendingOtp;

  /// No description provided for @errorSendingResetEmail.
  ///
  /// In en, this message translates to:
  /// **'Error sending password reset email.'**
  String get errorSendingResetEmail;

  /// No description provided for @errorSettingDocument.
  ///
  /// In en, this message translates to:
  /// **'Error setting document in Firestore.'**
  String get errorSettingDocument;

  /// No description provided for @errorSignout.
  ///
  /// In en, this message translates to:
  /// **'Error signing out user.'**
  String get errorSignout;

  /// No description provided for @errorSignup.
  ///
  /// In en, this message translates to:
  /// **'Error signing up user.'**
  String get errorSignup;

  /// No description provided for @errorUpdatingPassword.
  ///
  /// In en, this message translates to:
  /// **'Error updating password.'**
  String get errorUpdatingPassword;

  /// No description provided for @errorUploadingFile.
  ///
  /// In en, this message translates to:
  /// **'Error uploading file.'**
  String get errorUploadingFile;

  /// No description provided for @errorVerifyingOtp.
  ///
  /// In en, this message translates to:
  /// **'Error verifying OTP.'**
  String get errorVerifyingOtp;

  /// No description provided for @exitConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the application?'**
  String get exitConfirmationMessage;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// No description provided for @expenseCategoriesPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your expense categories will appear here'**
  String get expenseCategoriesPlaceholder;

  /// No description provided for @expenseManager.
  ///
  /// In en, this message translates to:
  /// **'Expense Manager'**
  String get expenseManager;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @facebookDescription.
  ///
  /// In en, this message translates to:
  /// **'Like and follow our page'**
  String get facebookDescription;

  /// No description provided for @failedPrecondition.
  ///
  /// In en, this message translates to:
  /// **'Operation failed due to unmet condition.'**
  String get failedPrecondition;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @feedbackDescription.
  ///
  /// In en, this message translates to:
  /// **'Tell us what you love about the app or what we can improve'**
  String get feedbackDescription;

  /// No description provided for @feedbackRequired.
  ///
  /// In en, this message translates to:
  /// **'Feedback is required'**
  String get feedbackRequired;

  /// No description provided for @feedbackSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Feedback sent successfully.'**
  String get feedbackSentSuccessfully;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @followOnSocialMedia.
  ///
  /// In en, this message translates to:
  /// **'Follow us on social media'**
  String get followOnSocialMedia;

  /// No description provided for @followUs.
  ///
  /// In en, this message translates to:
  /// **'Follow Us'**
  String get followUs;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @getsBack.
  ///
  /// In en, this message translates to:
  /// **'Gets back'**
  String get getsBack;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @getStartedTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Get Started!'**
  String get getStartedTitle;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get goodMorning;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get groupName;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @incomeExpense.
  ///
  /// In en, this message translates to:
  /// **'Income & Expense'**
  String get incomeExpense;

  /// No description provided for @incomeManager.
  ///
  /// In en, this message translates to:
  /// **'Income Manager'**
  String get incomeManager;

  /// No description provided for @instagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get instagram;

  /// No description provided for @instagramDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow for tips and updates'**
  String get instagramDescription;

  /// No description provided for @institution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get institution;

  /// No description provided for @internal.
  ///
  /// In en, this message translates to:
  /// **'Internal server error.'**
  String get internal;

  /// No description provided for @invalidAppCredential.
  ///
  /// In en, this message translates to:
  /// **'Invalid app credential.'**
  String get invalidAppCredential;

  /// No description provided for @invalidChecksum.
  ///
  /// In en, this message translates to:
  /// **'Invalid checksum detected.'**
  String get invalidChecksum;

  /// No description provided for @invalidCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid code provided.'**
  String get invalidCode;

  /// No description provided for @invalidCredential.
  ///
  /// In en, this message translates to:
  /// **'Invalid credential provided.'**
  String get invalidCredential;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address.'**
  String get invalidEmail;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number.'**
  String get invalidPhoneNumber;

  /// No description provided for @invalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code.'**
  String get invalidVerificationCode;

  /// No description provided for @invalidVerificationId.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification ID.'**
  String get invalidVerificationId;

  /// No description provided for @islandBudget.
  ///
  /// In en, this message translates to:
  /// **'Island Budget'**
  String get islandBudget;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last Updated'**
  String get lastUpdated;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @limitExceedAccounts.
  ///
  /// In en, this message translates to:
  /// **'Limit exceed, only 3 account allowed.'**
  String get limitExceedAccounts;

  /// No description provided for @limitExceedSplits.
  ///
  /// In en, this message translates to:
  /// **'Limit exceed, only 10 splits allowed.'**
  String get limitExceedSplits;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// No description provided for @linkedin.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get linkedin;

  /// No description provided for @linkedinDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect professionally'**
  String get linkedinDescription;

  /// No description provided for @linkReminder.
  ///
  /// In en, this message translates to:
  /// **'Link Reminder'**
  String get linkReminder;

  /// No description provided for @linkReminderMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you wish to link a transaction?'**
  String get linkReminderMessage;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @locationRequired.
  ///
  /// In en, this message translates to:
  /// **'Location is required'**
  String get locationRequired;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginNowDescription.
  ///
  /// In en, this message translates to:
  /// **'Login now to access faster internet in more than 90+ locations'**
  String get loginNowDescription;

  /// No description provided for @loginWithNumber.
  ///
  /// In en, this message translates to:
  /// **'Login with Number'**
  String get loginWithNumber;

  /// No description provided for @loginWithUsername.
  ///
  /// In en, this message translates to:
  /// **'Login with Username'**
  String get loginWithUsername;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutAllDevicesConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out from all devices?'**
  String get logoutAllDevicesConfirmation;

  /// No description provided for @logoutAllDevicesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have been logout from all devices except this.'**
  String get logoutAllDevicesMessage;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmation;

  /// No description provided for @logoutConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmationMessage;

  /// No description provided for @logoutFromAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Logout from all devices'**
  String get logoutFromAllDevices;

  /// No description provided for @logoutFromThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Logout from this device'**
  String get logoutFromThisDevice;

  /// No description provided for @logoutMessage.
  ///
  /// In en, this message translates to:
  /// **'You have been logout.'**
  String get logoutMessage;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutTitle;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @manageAccessAndDevices.
  ///
  /// In en, this message translates to:
  /// **'Manage Access and Devices'**
  String get manageAccessAndDevices;

  /// No description provided for @manageDevicesDescription.
  ///
  /// In en, this message translates to:
  /// **'View and manage devices that have access to your account'**
  String get manageDevicesDescription;

  /// No description provided for @manageSecurityPreferences.
  ///
  /// In en, this message translates to:
  /// **'Manage your account security preferences'**
  String get manageSecurityPreferences;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;
  String get contactSupport;

  /// No description provided for @missingAppCredential.
  ///
  /// In en, this message translates to:
  /// **'Missing app credential.'**
  String get missingAppCredential;

  /// No description provided for @missingCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code is missing.'**
  String get missingCode;

  /// No description provided for @missingPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Missing phone number.'**
  String get missingPhoneNumber;

  /// No description provided for @missingVerificationId.
  ///
  /// In en, this message translates to:
  /// **'Verification ID is missing.'**
  String get missingVerificationId;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @moneyManager.
  ///
  /// In en, this message translates to:
  /// **'Money Manager'**
  String get moneyManager;

  /// No description provided for @myAddress.
  ///
  /// In en, this message translates to:
  /// **'My Address'**
  String get myAddress;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameInvalidCharacters.
  ///
  /// In en, this message translates to:
  /// **'Name can only contain letters, spaces, and dashes'**
  String get nameInvalidCharacters;

  /// No description provided for @nameOfReminder.
  ///
  /// In en, this message translates to:
  /// **'Name of Reminder'**
  String get nameOfReminder;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get nameRequired;

  /// No description provided for @nameSingleSpace.
  ///
  /// In en, this message translates to:
  /// **'Please enter only one space at a time'**
  String get nameSingleSpace;

  /// No description provided for @nameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Name cannot exceed 15 characters'**
  String get nameTooLong;

  /// No description provided for @netIncome.
  ///
  /// In en, this message translates to:
  /// **'Net income'**
  String get netIncome;

  /// No description provided for @netTotal.
  ///
  /// In en, this message translates to:
  /// **'Net Total'**
  String get netTotal;

  /// No description provided for @networkRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Network request failed. Please check your connection.'**
  String get networkRequestFailed;

  /// No description provided for @newOffer.
  ///
  /// In en, this message translates to:
  /// **'New offer'**
  String get newOffer;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @news.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @noAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No accounts found'**
  String get noAccountsFound;

  /// No description provided for @noBudgetSet.
  ///
  /// In en, this message translates to:
  /// **'No budget set'**
  String get noBudgetSet;

  /// No description provided for @noBudgetsYet.
  ///
  /// In en, this message translates to:
  /// **'No budgets Yet'**
  String get noBudgetsYet;

  /// No description provided for @noContent.
  ///
  /// In en, this message translates to:
  /// **'No content available.'**
  String get noContent;

  /// No description provided for @noDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get noDate;

  /// No description provided for @noDateSelected.
  ///
  /// In en, this message translates to:
  /// **'No date selected'**
  String get noDateSelected;

  /// No description provided for @noDevicesConnected.
  ///
  /// In en, this message translates to:
  /// **'No devices connected'**
  String get noDevicesConnected;

  /// No description provided for @noExpensesYet.
  ///
  /// In en, this message translates to:
  /// **'No Expenses Yet'**
  String get noExpensesYet;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your network.'**
  String get noInternetConnection;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @noParticipants.
  ///
  /// In en, this message translates to:
  /// **'No participants'**
  String get noParticipants;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @noSecurityFound.
  ///
  /// In en, this message translates to:
  /// **'No Security Found'**
  String get noSecurityFound;

  /// No description provided for @noSplitsYet.
  ///
  /// In en, this message translates to:
  /// **'No Splits Yet'**
  String get noSplitsYet;

  /// No description provided for @noTransactionOnSelectedDay.
  ///
  /// In en, this message translates to:
  /// **'No transaction on selected day'**
  String get noTransactionOnSelectedDay;

  /// No description provided for @noTransactionsFound.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get noTransactionsFound;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @noteMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Note cannot exceed 500 characters'**
  String get noteMaxLength;

  /// No description provided for @noteMinLength.
  ///
  /// In en, this message translates to:
  /// **'Note must be at least 2 characters long'**
  String get noteMinLength;

  /// No description provided for @notePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your note here...'**
  String get notePlaceholder;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Requested resource not found.'**
  String get notFound;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsPreference.
  ///
  /// In en, this message translates to:
  /// **'Notifications Preference'**
  String get notificationsPreference;

  /// No description provided for @notifiedViaEmail.
  ///
  /// In en, this message translates to:
  /// **'Get notified via email'**
  String get notifiedViaEmail;

  /// No description provided for @notifiedViaWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Get notified via whatsapp'**
  String get notifiedViaWhatsapp;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @objectNotFound.
  ///
  /// In en, this message translates to:
  /// **'Object not found in storage.'**
  String get objectNotFound;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @office.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get office;

  /// No description provided for @ofYour.
  ///
  /// In en, this message translates to:
  /// **'of your'**
  String get ofYour;

  /// No description provided for @older.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get older;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @operationCancelled.
  ///
  /// In en, this message translates to:
  /// **'Operation was cancelled.'**
  String get operationCancelled;

  /// No description provided for @operationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This operation is not allowed.'**
  String get operationNotAllowed;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get orContinueWith;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @outOfRange.
  ///
  /// In en, this message translates to:
  /// **'Value is out of range.'**
  String get outOfRange;

  /// No description provided for @overallBudget.
  ///
  /// In en, this message translates to:
  /// **'Overall Budget'**
  String get overallBudget;

  /// No description provided for @overpaid.
  ///
  /// In en, this message translates to:
  /// **'Overpaid'**
  String get overpaid;

  /// No description provided for @overspent.
  ///
  /// In en, this message translates to:
  /// **'Overspent'**
  String get overspent;

  /// No description provided for @owes.
  ///
  /// In en, this message translates to:
  /// **'Owes:'**
  String get owes;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participants;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully.'**
  String get passwordUpdatedSuccessfully;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid:'**
  String get paid;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'people'**
  String get people;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'Per Day'**
  String get perDay;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to perform this action.'**
  String get permissionDenied;

  /// No description provided for @personalData.
  ///
  /// In en, this message translates to:
  /// **'Personal Data'**
  String get personalData;

  /// No description provided for @phoneAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already linked to another account.'**
  String get phoneAlreadyLinked;

  /// No description provided for @phoneAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already in use.'**
  String get phoneAlreadyUsed;

  /// No description provided for @phoneNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get phoneNumberRequired;

  /// No description provided for @photoLibrary.
  ///
  /// In en, this message translates to:
  /// **'Photo Library'**
  String get photoLibrary;

  /// No description provided for @pleaseAddCategoryBudget.
  ///
  /// In en, this message translates to:
  /// **'Please add a category budget for each category'**
  String get pleaseAddCategoryBudget;

  /// No description provided for @pleaseAgreeToPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the privacy policy and accept to share personal data.'**
  String get pleaseAgreeToPrivacyPolicy;

  /// No description provided for @pleaseEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount'**
  String get pleaseEnterAmount;

  /// No description provided for @pleaseEnterBudget.
  ///
  /// In en, this message translates to:
  /// **'Please enter a budget'**
  String get pleaseEnterBudget;

  /// No description provided for @pleaseEnterGroupName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a group name'**
  String get pleaseEnterGroupName;

  /// No description provided for @pleaseEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get pleaseEnterName;

  /// No description provided for @pleaseEnterNote.
  ///
  /// In en, this message translates to:
  /// **'Please enter a note'**
  String get pleaseEnterNote;

  /// No description provided for @pleaseEnterReminderName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name of reminder'**
  String get pleaseEnterReminderName;

  /// No description provided for @pleaseEnterTotalExpense.
  ///
  /// In en, this message translates to:
  /// **'Please enter a total expense'**
  String get pleaseEnterTotalExpense;

  /// No description provided for @pleaseEnterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get pleaseEnterValidAmount;

  /// No description provided for @pleaseSelectAccount.
  ///
  /// In en, this message translates to:
  /// **'Please select an account'**
  String get pleaseSelectAccount;

  /// No description provided for @pleaseSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get pleaseSelectCategory;

  /// No description provided for @pleaseSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Please select a date'**
  String get pleaseSelectDate;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @projectNotFound.
  ///
  /// In en, this message translates to:
  /// **'Project not found.'**
  String get projectNotFound;

  /// No description provided for @promotion.
  ///
  /// In en, this message translates to:
  /// **'Promotion'**
  String get promotion;

  /// No description provided for @providerAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This provider is already linked to your account.'**
  String get providerAlreadyLinked;

  /// No description provided for @quotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Quota exceeded. Please try again later.'**
  String get quotaExceeded;

  /// No description provided for @quotaExceededStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage quota exceeded.'**
  String get quotaExceededStorage;

  /// No description provided for @rateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate us'**
  String get rateUs;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @receiveNotificationsForCommunity.
  ///
  /// In en, this message translates to:
  /// **'Recieve notifications for community'**
  String get receiveNotificationsForCommunity;

  /// No description provided for @receiveNotificationsForNews.
  ///
  /// In en, this message translates to:
  /// **'Recieve notifications for news'**
  String get receiveNotificationsForNews;

  /// No description provided for @receiveNotificationsForOffer.
  ///
  /// In en, this message translates to:
  /// **'Recieve notifications for offer'**
  String get receiveNotificationsForOffer;

  /// No description provided for @receiveNotificationsForPromotion.
  ///
  /// In en, this message translates to:
  /// **'Recieve notifications for promotion'**
  String get receiveNotificationsForPromotion;

  /// No description provided for @safeDailySpend.
  ///
  /// In en, this message translates to:
  /// **'Safe Daily Spend'**
  String get safeDailySpend;

  /// No description provided for @safeToSpend.
  ///
  /// In en, this message translates to:
  /// **'Safe to spend'**
  String get safeToSpend;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @reminderAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Reminder Added successfully'**
  String get reminderAddedSuccessfully;

  /// No description provided for @reminderDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have deleted the reminder.'**
  String get reminderDeletedMessage;

  /// No description provided for @reminderLinkedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Reminder linked successfully'**
  String get reminderLinkedSuccessfully;

  /// No description provided for @reminderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name of ECS/insurance/maintenance'**
  String get reminderNameHint;

  /// No description provided for @reminderNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your name of reminder here...'**
  String get reminderNamePlaceholder;

  /// No description provided for @reminderUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Reminder Updated successfully'**
  String get reminderUpdatedSuccessfully;

  /// No description provided for @repeatTransaction.
  ///
  /// In en, this message translates to:
  /// **'Repeat Transaction'**
  String get repeatTransaction;

  /// No description provided for @repeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get repeats;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @requiresRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'Please log in again before performing this operation.'**
  String get requiresRecentLogin;

  /// No description provided for @resetPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email and we\'ll send you a link to reset your password.'**
  String get resetPasswordDescription;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password 🔑'**
  String get resetPasswordTitle;

  /// No description provided for @resetpasswordLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Reset password link sent to your email address. Please check your inbox.'**
  String get resetpasswordLinkSent;

  /// No description provided for @resourceExhausted.
  ///
  /// In en, this message translates to:
  /// **'Resource limit exceeded.'**
  String get resourceExhausted;

  /// No description provided for @retryLimitExceeded.
  ///
  /// In en, this message translates to:
  /// **'Retry limit exceeded. Please try again.'**
  String get retryLimitExceeded;

  /// No description provided for @sallary.
  ///
  /// In en, this message translates to:
  /// **'Sallary'**
  String get sallary;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save Account'**
  String get saveAccount;

  /// No description provided for @saveAmount.
  ///
  /// In en, this message translates to:
  /// **'Save amount'**
  String get saveAmount;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @saveNote.
  ///
  /// In en, this message translates to:
  /// **'Save Note'**
  String get saveNote;

  /// No description provided for @saveReminderName.
  ///
  /// In en, this message translates to:
  /// **'Save Reminder\'s Name'**
  String get saveReminderName;

  /// No description provided for @scanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan Receipt'**
  String get scanReceipt;

  /// No description provided for @school.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get school;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchCountry.
  ///
  /// In en, this message translates to:
  /// **'Search country'**
  String get searchCountry;

  /// No description provided for @searchForTransactions.
  ///
  /// In en, this message translates to:
  /// **'Search for transactions'**
  String get searchForTransactions;

  /// No description provided for @searchTransaction.
  ///
  /// In en, this message translates to:
  /// **'Search Transaction'**
  String get searchTransaction;

  /// No description provided for @secureFinanceManager.
  ///
  /// In en, this message translates to:
  /// **'Secure Finance Manager'**
  String get secureFinanceManager;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @securitySettings.
  ///
  /// In en, this message translates to:
  /// **'Security Settings'**
  String get securitySettings;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategory;

  /// No description provided for @selectCategoryToAdd.
  ///
  /// In en, this message translates to:
  /// **'Select a category to add to your budget'**
  String get selectCategoryToAdd;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectImageSource.
  ///
  /// In en, this message translates to:
  /// **'Select Image Source'**
  String get selectImageSource;

  /// No description provided for @selectInstitution.
  ///
  /// In en, this message translates to:
  /// **'Select Institution'**
  String get selectInstitution;

  /// No description provided for @selectedDate.
  ///
  /// In en, this message translates to:
  /// **'Selected Date'**
  String get selectedDate;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedback;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get sessionExpired;

  /// No description provided for @setBudget.
  ///
  /// In en, this message translates to:
  /// **'Set Budget'**
  String get setBudget;

  /// No description provided for @setDate.
  ///
  /// In en, this message translates to:
  /// **'Set Date'**
  String get setDate;

  /// No description provided for @setMonthlyBudget.
  ///
  /// In en, this message translates to:
  /// **'Set Monthly Budget'**
  String get setMonthlyBudget;

  /// No description provided for @settled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settled;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get signInFailed;

  /// No description provided for @signInSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sign in successfully'**
  String get signInSuccess;

  /// No description provided for @signOutAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Sign Out All Devices'**
  String get signOutAllDevices;

  /// No description provided for @signOutAllDevicesDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign out from all devices except this one'**
  String get signOutAllDevicesDescription;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @signUpSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sign up successfully'**
  String get signUpSuccess;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// No description provided for @spend.
  ///
  /// In en, this message translates to:
  /// **'Spend'**
  String get spend;

  /// No description provided for @spent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get spent;

  /// No description provided for @splitAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Split Added successfully'**
  String get splitAddedSuccessfully;

  /// No description provided for @splitDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have deleted the split.'**
  String get splitDeletedMessage;

  /// No description provided for @splitDetails.
  ///
  /// In en, this message translates to:
  /// **'Split Details'**
  String get splitDetails;

  /// No description provided for @splitUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Split Updated successfully'**
  String get splitUpdatedSuccessfully;

  /// No description provided for @splitWith.
  ///
  /// In en, this message translates to:
  /// **'Split With'**
  String get splitWith;

  /// No description provided for @splits.
  ///
  /// In en, this message translates to:
  /// **'Splits'**
  String get splits;

  /// No description provided for @startingBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'For reference only. You can enter any number — real account numbers are not required.'**
  String get startingBalanceHint;

  /// No description provided for @startingBalanceOptional.
  ///
  /// In en, this message translates to:
  /// **'Starting Balance (Optional)'**
  String get startingBalanceOptional;

  /// No description provided for @stayUpdated.
  ///
  /// In en, this message translates to:
  /// **'Stay updated with our latest news and updates'**
  String get stayUpdated;

  /// No description provided for @subcategories.
  ///
  /// In en, this message translates to:
  /// **'subcategories'**
  String get subcategories;

  /// No description provided for @subTitleOnbOne.
  ///
  /// In en, this message translates to:
  /// **'Track, save, and manage your finances efficiently with Spender.'**
  String get subTitleOnbOne;

  /// No description provided for @subTitleOnbThree.
  ///
  /// In en, this message translates to:
  /// **'Spender helps you achieve financial goals with clarity and control.'**
  String get subTitleOnbThree;

  /// No description provided for @subTitleOnbTwo.
  ///
  /// In en, this message translates to:
  /// **'Get insights into your spending habits with beautiful visualizations.'**
  String get subTitleOnbTwo;

  /// No description provided for @submitFeedback.
  ///
  /// In en, this message translates to:
  /// **'Submit Feedback'**
  String get submitFeedback;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @systemVersion.
  ///
  /// In en, this message translates to:
  /// **'System Version'**
  String get systemVersion;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditions;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @tiktok.
  ///
  /// In en, this message translates to:
  /// **'TikTok'**
  String get tiktok;

  /// No description provided for @tiktokDescription.
  ///
  /// In en, this message translates to:
  /// **'Watch short financial tips'**
  String get tiktokDescription;

  /// No description provided for @timeLine.
  ///
  /// In en, this message translates to:
  /// **'Time Line'**
  String get timeLine;

  /// No description provided for @timeoutError.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again.'**
  String get timeoutError;

  /// No description provided for @titleOnbOne.
  ///
  /// In en, this message translates to:
  /// **'Simply way to manage your money'**
  String get titleOnbOne;

  /// No description provided for @titleOnbThree.
  ///
  /// In en, this message translates to:
  /// **'Take control of your finance'**
  String get titleOnbThree;

  /// No description provided for @titleOnbTwo.
  ///
  /// In en, this message translates to:
  /// **'Track your expense easily with Spender'**
  String get titleOnbTwo;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get tooManyRequests;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @totalExpense.
  ///
  /// In en, this message translates to:
  /// **'Total Expense'**
  String get totalExpense;

  /// No description provided for @totalIncome.
  ///
  /// In en, this message translates to:
  /// **'Total income'**
  String get totalIncome;

  /// No description provided for @totalOwed.
  ///
  /// In en, this message translates to:
  /// **'Total Owed'**
  String get totalOwed;

  /// No description provided for @totalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid'**
  String get totalPaid;

  /// No description provided for @totalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get totalSpent;

  /// No description provided for @transaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get transaction;

  /// No description provided for @transactionAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Transaction Added successfully'**
  String get transactionAddedSuccessfully;

  /// No description provided for @transactionDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have deleted the transaction.'**
  String get transactionDeletedMessage;

  /// No description provided for @transactionDetails.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get transactionDetails;

  /// No description provided for @transactionUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Transaction Updated successfully'**
  String get transactionUpdatedSuccessfully;

  /// No description provided for @transactionsFound.
  ///
  /// In en, this message translates to:
  /// **'transactions found'**
  String get transactionsFound;

  /// No description provided for @transactionsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your transactions will appear here'**
  String get transactionsPlaceholder;

  /// No description provided for @trends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get trends;

  /// No description provided for @twitter.
  ///
  /// In en, this message translates to:
  /// **'Twitter'**
  String get twitter;

  /// No description provided for @twitterDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow for news and announcements'**
  String get twitterDescription;

  /// No description provided for @twoFactorUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Two factor updated successfully.'**
  String get twoFactorUpdatedSuccessfully;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @typeYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Type your feedback here'**
  String get typeYourFeedback;

  /// No description provided for @unauthenticated.
  ///
  /// In en, this message translates to:
  /// **'You are not authenticated.'**
  String get unauthenticated;

  /// No description provided for @unauthenticatedStorage.
  ///
  /// In en, this message translates to:
  /// **'Unauthenticated access to storage.'**
  String get unauthenticatedStorage;

  /// No description provided for @unauthorizedStorage.
  ///
  /// In en, this message translates to:
  /// **'You are not authorized to access this storage resource.'**
  String get unauthorizedStorage;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Service is temporarily unavailable. Please try again later.'**
  String get unavailable;

  /// No description provided for @unimplemented.
  ///
  /// In en, this message translates to:
  /// **'Feature not implemented.'**
  String get unimplemented;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get unknown;

  /// No description provided for @unnamedGroup.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Group'**
  String get unnamedGroup;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @updateAccount.
  ///
  /// In en, this message translates to:
  /// **'Update Account'**
  String get updateAccount;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update your password'**
  String get updatePassword;

  /// No description provided for @updateSplitGroup.
  ///
  /// In en, this message translates to:
  /// **'Update split group'**
  String get updateSplitGroup;

  /// No description provided for @updateTransaction.
  ///
  /// In en, this message translates to:
  /// **'Update Transaction'**
  String get updateTransaction;

  /// No description provided for @updatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Updating Account..'**
  String get updatingAccount;

  /// No description provided for @updatingProfile.
  ///
  /// In en, this message translates to:
  /// **'Updating profile...'**
  String get updatingProfile;

  /// No description provided for @updatingReminder.
  ///
  /// In en, this message translates to:
  /// **'Updating Reminder..'**
  String get updatingReminder;

  /// No description provided for @updatingSplit.
  ///
  /// In en, this message translates to:
  /// **'Updating split..'**
  String get updatingSplit;

  /// No description provided for @updatingTransaction.
  ///
  /// In en, this message translates to:
  /// **'Updating Transaction..'**
  String get updatingTransaction;

  /// No description provided for @used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get used;

  /// No description provided for @userCancelled.
  ///
  /// In en, this message translates to:
  /// **'You cancelled the sign-in process.'**
  String get userCancelled;

  /// No description provided for @userDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user account has been disabled.'**
  String get userDisabled;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get userNotFound;

  /// No description provided for @visitOurWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit our website'**
  String get visitOurWebsite;

  /// No description provided for @weakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak.'**
  String get weakPassword;

  /// No description provided for @whatKindTransaction.
  ///
  /// In en, this message translates to:
  /// **'What kind of\ntransaction it is?'**
  String get whatKindTransaction;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp'**
  String get whatsapp;

  /// No description provided for @writeName.
  ///
  /// In en, this message translates to:
  /// **'Write a name'**
  String get writeName;

  /// No description provided for @writeNote.
  ///
  /// In en, this message translates to:
  /// **'Write a Note'**
  String get writeNote;

  /// No description provided for @wrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get wrongPassword;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @youGet.
  ///
  /// In en, this message translates to:
  /// **'You get'**
  String get youGet;

  /// No description provided for @youHaveSpent.
  ///
  /// In en, this message translates to:
  /// **'You have spent'**
  String get youHaveSpent;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'your name'**
  String get yourName;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goal;

  /// No description provided for @createGoal.
  ///
  /// In en, this message translates to:
  /// **'Create Goal'**
  String get createGoal;

  /// No description provided for @goalName.
  ///
  /// In en, this message translates to:
  /// **'Goal Name'**
  String get goalName;

  /// No description provided for @pleaseEnterGoalName.
  ///
  /// In en, this message translates to:
  /// **'Please enter goal name'**
  String get pleaseEnterGoalName;

  /// No description provided for @targetAmount.
  ///
  /// In en, this message translates to:
  /// **'Target Amount'**
  String get targetAmount;

  /// No description provided for @pleaseEnterTargetAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter target amount'**
  String get pleaseEnterTargetAmount;

  /// No description provided for @initialAmountOptional.
  ///
  /// In en, this message translates to:
  /// **'Initial Saved Amount (Optional)'**
  String get initialAmountOptional;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @targetDateOptional.
  ///
  /// In en, this message translates to:
  /// **'Target Date (Optional)'**
  String get targetDateOptional;

  /// No description provided for @goalType.
  ///
  /// In en, this message translates to:
  /// **'Goal Type'**
  String get goalType;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @noGoalsYet.
  ///
  /// In en, this message translates to:
  /// **'No goals yet'**
  String get noGoalsYet;

  /// No description provided for @editGoal.
  ///
  /// In en, this message translates to:
  /// **'Edit Goal'**
  String get editGoal;

  /// No description provided for @updateGoal.
  ///
  /// In en, this message translates to:
  /// **'Update Goal'**
  String get updateGoal;

  /// No description provided for @selectGoalType.
  ///
  /// In en, this message translates to:
  /// **'Select Goal Type'**
  String get selectGoalType;

  /// No description provided for @goalUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Goal updated successfully'**
  String get goalUpdatedSuccessfully;

  /// No description provided for @goalAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Goal added successfully'**
  String get goalAddedSuccessfully;

  /// No description provided for @deleteGoal.
  ///
  /// In en, this message translates to:
  /// **'Delete Goal'**
  String get deleteGoal;

  /// No description provided for @goalDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Goal deleted successfully'**
  String get goalDeletedSuccessfully;

  /// No description provided for @addingContribution.
  ///
  /// In en, this message translates to:
  /// **'Adding contribution'**
  String get addingContribution;

  /// No description provided for @contributionAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Contribution added successfully'**
  String get contributionAddedSuccessfully;

  /// No description provided for @addContribution.
  ///
  /// In en, this message translates to:
  /// **'Add Contribution'**
  String get addContribution;

  /// No description provided for @addingGoal.
  ///
  /// In en, this message translates to:
  /// **'Adding goal'**
  String get addingGoal;

  /// No description provided for @updatingGoal.
  ///
  /// In en, this message translates to:
  /// **'Updating goal'**
  String get updatingGoal;

  /// No description provided for @contributions.
  ///
  /// In en, this message translates to:
  /// **'Contributions'**
  String get contributions;

  /// No description provided for @noContributions.
  ///
  /// In en, this message translates to:
  /// **'No contributions'**
  String get noContributions;

  /// No description provided for @deleteContribution.
  ///
  /// In en, this message translates to:
  /// **'Delete Contribution'**
  String get deleteContribution;

  /// No description provided for @deleteContributionConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this contribution?'**
  String get deleteContributionConfirmation;

  /// No description provided for @contributionDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Contribution deleted successfully'**
  String get contributionDeletedSuccessfully;

  String get transactionHistory ;
  String get confirmDeleteAccount;

/// No description provided for @availableCategories.
///
/// In en, this message translates to:
/// **'Available Categories'**
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
