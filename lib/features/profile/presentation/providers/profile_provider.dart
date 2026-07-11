import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/profile/domain/usecases/current_user.dart';
import 'package:spender/features/profile/domain/usecases/update_password.dart';
import 'package:spender/features/profile/domain/usecases/update_profile.dart';
import 'package:spender/features/profile/presentation/bottom_sheets/image_source_bottomsheet.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/toast/toast.dart';

enum GenderEnum {
  male,
  female;

  String getName() {
    switch (this) {
      case GenderEnum.male:
        return "Male";
      case GenderEnum.female:
        return "Female";
    }
  }
}

class ProfileProvider extends ChangeNotifier {
  UserModel? user;
  GenderEnum selectedGender = GenderEnum.male;
  void setGender(GenderEnum gender) {
    selectedGender = gender;
    notifyListeners();
  }

  Future<void> getUser(BuildContext context) async {
    try {
      final currentUsecase = sl<CurrentUserUsecase>();
      final output = await currentUsecase(CurrentUserUsecaseInput());
      user = output.user;
      await applyStreakDecayIfNeeded(context);
      setGender(user!.gender == "Male"
          ? GenderEnum.male
          : user!.gender == "Female"
          ? GenderEnum.female
          : GenderEnum.male);
      setCountry(countries.firstWhere(
              (element) => element.code == (user!.countryCode ?? "US")));
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> applyStreakDecayIfNeeded(BuildContext context) async {
    final currentUser = user;
    final lastUpdate = currentUser?.lastStreakUpdate?.toDate();
    if (currentUser == null || lastUpdate == null) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lastDay = DateTime(lastUpdate.year, lastUpdate.month, lastUpdate.day);
    final daysDiff = today.difference(lastDay).inDays;
    if (daysDiff < 2) return;

    final currentStreak = currentUser.streak ?? 0;
    final decayedStreak = _previousLevelMax(currentStreak);
    if (decayedStreak == currentStreak) return;

    await updateProfile(
      context: context,
      value: currentUser.copyWith(
        streak: decayedStreak,
        lastStreakUpdate: Timestamp.fromDate(today),
      ),
    );
  }

  int _previousLevelMax(int streak) {
    if (streak >= 365) return 364;
    if (streak >= 90) return 89;
    if (streak >= 60) return 59;
    if (streak >= 30) return 29;
    if (streak >= 7) return 6;
    return 0;
  }

  Country selectedCountry =
  countries.firstWhere((element) => element.code == "US");
  void setCountry(Country? country) {
    selectedCountry =
        country ?? countries.firstWhere((element) => element.code == "US");
    notifyListeners();
  }

  Future<void> updateProfile({
    required BuildContext context,
    required UserModel value,
  }) async {
    try {
      final updateUsecase = sl<UpdateProfileUsecase>();
      final input = UpdateProfileUsecaseInput(user: value, image: profileImage);
      await updateUsecase(input);
      if (!context.mounted) return;
      await getUser(context);
      profileImage = null;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  File? profileImage;

  ImagePicker picker = ImagePicker();
  Future<void> getProfileImage(BuildContext context) async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    ImageSource? mediaSource = await imageSourceBottomSheet(context);
    if (mediaSource == null) return;
    final pickedFile = await picker.pickImage(
      source: mediaSource,
      imageQuality: 50,
    );
    if (pickedFile != null) {
      final fileSize = await pickedFile.length();

      if (fileSize <= 10 * 1024 * 1024) {
        profileImage = File(pickedFile.path);
      } else {
        showToast(
            msg: "Image size should be less than 10MB", color: theme.error);
      }
      notifyListeners();
    }
  }

  Future<void> updatePassword(
      {required BuildContext context,
        required String password,
        required String newPassword}) async {
    try {
      final updatepasswordUsecase = sl<UpdatePasswordUsecase>();
      final input = UpdatePasswordUsecaseInput(
          oldPassword: password, newPassword: newPassword);
      await updatepasswordUsecase(input);
    } on MessageException {
      rethrow;
    }
  }
}

// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl_phone_field/countries.dart';
// import 'package:provider/provider.dart';
// import 'package:spender/features/auth/domain/model/user_model.dart';
// import 'package:spender/features/profile/domain/usecases/current_user.dart';
// import 'package:spender/features/profile/domain/usecases/update_password.dart';
// import 'package:spender/features/profile/domain/usecases/update_profile.dart';
// import 'package:spender/features/profile/presentation/bottom_sheets/image_source_bottomsheet.dart';
// import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
// import 'package:spender/util/di/di.dart';
// import 'package:spender/util/exceptions/message_exception.dart';
// import 'package:spender/util/toast/toast.dart';
//
// enum GenderEnum {
//   male,
//   female;
//
//   String getName() {
//     switch (this) {
//       case GenderEnum.male:
//         return "Male";
//       case GenderEnum.female:
//         return "Female";
//     }
//   }
// }
//
// class ProfileProvider extends ChangeNotifier {
//   UserModel? user;
//   GenderEnum selectedGender = GenderEnum.male;
//   void setGender(GenderEnum gender) {
//     selectedGender = gender;
//     notifyListeners();
//   }
//
//   Future<void> getUser(BuildContext context) async {
//     try {
//       final currentUsecase = sl<CurrentUserUsecase>();
//       final output = await currentUsecase(CurrentUserUsecaseInput());
//       user = output.user;
//       setGender(user!.gender == "Male"
//           ? GenderEnum.male
//           : user!.gender == "Female"
//               ? GenderEnum.female
//               : GenderEnum.male);
//       setCountry(countries.firstWhere(
//           (element) => element.code == (user!.countryCode ?? "US")));
//       notifyListeners();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   Country selectedCountry =
//       countries.firstWhere((element) => element.code == "US");
//   void setCountry(Country? country) {
//     selectedCountry =
//         country ?? countries.firstWhere((element) => element.code == "US");
//     notifyListeners();
//   }
//
//   Future<void> updateProfile({
//     required BuildContext context,
//     required UserModel value,
//   }) async {
//     try {
//       final updateUsecase = sl<UpdateProfileUsecase>();
//       final input = UpdateProfileUsecaseInput(user: value, image: profileImage);
//       await updateUsecase(input);
//       if (!context.mounted) return;
//       await getUser(context);
//       profileImage = null;
//       notifyListeners();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   File? profileImage;
//
//   ImagePicker picker = ImagePicker();
//   Future<void> getProfileImage(BuildContext context) async {
//     final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
//     ImageSource? mediaSource = await imageSourceBottomSheet(context);
//     if (mediaSource == null) return;
//     final pickedFile = await picker.pickImage(
//       source: mediaSource,
//       imageQuality: 50,
//     );
//     if (pickedFile != null) {
//       final fileSize = await pickedFile.length();
//
//       if (fileSize <= 10 * 1024 * 1024) {
//         profileImage = File(pickedFile.path);
//       } else {
//         showToast(
//             msg: "Image size should be less than 10MB", color: theme.error);
//       }
//       notifyListeners();
//     }
//   }
//
//   Future<void> updatePassword(
//       {required BuildContext context,
//       required String password,
//       required String newPassword}) async {
//     try {
//       final updatepasswordUsecase = sl<UpdatePasswordUsecase>();
//       final input = UpdatePasswordUsecaseInput(
//           oldPassword: password, newPassword: newPassword);
//       await updatepasswordUsecase(input);
//     } on MessageException {
//       rethrow;
//     }
//   }
// }
