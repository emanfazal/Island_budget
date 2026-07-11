import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_radio.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/email_input_field.dart';
import 'package:spender/common/widgets/name_input_field.dart';
import 'package:spender/common/widgets/phone_input_field.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  @override
  void initState() {
    super.initState();
    setFields();
  }

  Future<void> setFields() async {
    final profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    await profileProvider.getUser(context);
    nameController.text = profileProvider.user!.name ?? "";
    emailController.text = profileProvider.user!.email ?? "";
    dobController.text = profileProvider.user!.dateOfBirth ?? "";
    phoneController.text = profileProvider.user!.phoneNumber ?? "";
    locationController.text = profileProvider.user!.location ?? "";
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  Future<void> updateProfile() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(
        context,
        AppLocalizations.of(context)!.updatingProfile,
      );
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      final user = profileProvider.user?.copyWith(
        name: nameController.text,
        phoneNumber: phoneController.text,
        dateOfBirth: dobController.text,
        gender: profileProvider.selectedGender.getName(),
        countryCode: profileProvider.selectedCountry.code,
        location: locationController.text,
        dialCode: profileProvider.selectedCountry.dialCode,
      );
      await profileProvider.updateProfile(context: context, value: user!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.profileUpdated,
          color: theme.success);
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.read<ThemeProvider>().colors;

    return Scaffold(
      backgroundColor: theme.secondaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            GoRouter.of(context).pop();
          },
          child: Container(
            margin: EdgeInsets.only(left: 16.w),
            child: Icon(
              Icons.arrow_back,
              color: theme.primaryText,
            ),
          ),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.editProfile,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        actions: [],
        centerTitle: false,
        elevation: 0.0,
      ),
      body: Consumer<ProfileProvider>(
        builder: (context, profileProvider, child) => Form(
          key: formKey,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.hb,
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Profile Image
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 100.w,
                                height: 100.h,
                                child: Stack(
                                  alignment: AlignmentDirectional.bottomEnd,
                                  children: [
                                    Container(
                                      width: 100.w,
                                      height: 100.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: profileProvider.profileImage !=
                                                  null
                                              ? FileImage(profileProvider
                                                      .profileImage!)
                                                  as ImageProvider
                                              : NetworkImage(
                                                  profileProvider
                                                          .user?.imageUrl ??
                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/0xnnmybw2a09/Avatar-23.jpeg',
                                                ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () {
                                        profileProvider
                                            .getProfileImage(context);
                                      },
                                      child: Container(
                                        width: 32.w,
                                        height: 32.h,
                                        decoration: BoxDecoration(
                                          color: theme.primary,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: theme.secondaryBackground,
                                            width: 2.w,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.edit,
                                          color: theme.info,
                                          size: 16.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          32.hb,

                          // Name Field
                          NameInputField(
                            hintText: AppLocalizations.of(context)!.name,
                            controller: nameController,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 12.w, right: 5.w),
                              child: Icon(
                                TablerIcons.user,
                                color: theme.primaryText,
                                size: 16.sp,
                              ),
                            ),
                          ),
                          15.hb,

                          // Email Field
                          EmailInputField(
                            hintText: AppLocalizations.of(context)!.email,
                            controller: emailController,
                            readOnly: true,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 12.w, right: 5.w),
                              child: Icon(
                                TablerIcons.mail,
                                color: theme.primaryText,
                                size: 16.sp,
                              ),
                            ),
                          ),
                          15.hb,

                          // Mobile Field

                          PhoneInputField(
                              hintText: AppLocalizations.of(context)!.mobile,
                              keyboardType: TextInputType.number,
                              controller: phoneController,
                              initialCountryCode:
                                  profileProvider.selectedCountry.code,
                              onCountryChanged: (country) {
                                profileProvider.setCountry(country);
                              }),
                          15.hb,
                          // Gender Field
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: AppLocalizations.of(context)!.gender,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: theme.primaryText,
                              ),
                              8.hb,
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () {
                                        profileProvider
                                            .setGender(GenderEnum.male);
                                      },
                                      child: Container(
                                        height: 42.h,
                                        decoration: BoxDecoration(
                                          color: theme.primaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        child: Row(
                                          children: [
                                            10.wb,
                                            AppRadio(
                                                isSelected: profileProvider
                                                        .selectedGender ==
                                                    GenderEnum.male,
                                                onSelect: () {
                                                  profileProvider.setGender(
                                                      GenderEnum.male);
                                                }),
                                            10.wb,
                                            AppText(
                                              text: GenderEnum.male.getName(),
                                              color: theme.primaryText,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  14.wb,
                                  Expanded(
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () {
                                        profileProvider
                                            .setGender(GenderEnum.female);
                                      },
                                      child: Container(
                                        height: 42.h,
                                        decoration: BoxDecoration(
                                          color: theme.primaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        child: Row(
                                          children: [
                                            10.wb,
                                            AppRadio(
                                                isSelected: profileProvider
                                                        .selectedGender ==
                                                    GenderEnum.female,
                                                onSelect: () {
                                                  profileProvider.setGender(
                                                      GenderEnum.female);
                                                }),
                                            10.wb,
                                            AppText(
                                              text: GenderEnum.female.getName(),
                                              color: theme.primaryText,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          15.hb,

                          // Birth Date Field
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomTextFormField(
                                controller: dobController,
                                hintText:
                                    AppLocalizations.of(context)!.birthDate,
                                inputFormatters: [
                                  MaskTextInputFormatter(mask: '##/##/####'),
                                ],
                                keyboardType: TextInputType.number,
                                prefixIcon: Padding(
                                  padding:
                                      EdgeInsets.only(left: 12.w, right: 5.w),
                                  child: Icon(
                                    TablerIcons.calendar_event,
                                    color: theme.primaryText,
                                    size: 16.sp,
                                  ),
                                ),

                                /// ✅ Added validator
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return AppLocalizations.of(context)!
                                        .birthDateRequired;
                                  }

                                  // Match format DD/MM/YYYY
                                  final regex = RegExp(
                                      r'^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/[0-9]{4}$');
                                  if (!regex.hasMatch(value)) {
                                    return AppLocalizations.of(context)!
                                        .birthDateInvalidFormat;
                                  }

                                  try {
                                    final parts = value.split('/');
                                    final day = int.parse(parts[0]);
                                    final month = int.parse(parts[1]);
                                    final year = int.parse(parts[2]);
                                    final date = DateTime(year, month, day);
                                    final now = DateTime.now();

                                    // Prevent future dates or impossible ages
                                    if (date.isAfter(now)) {
                                      return AppLocalizations.of(context)!
                                          .birthDateFuture;
                                    }

                                    // Optional: ensure user is at least 10 years old
                                    if (now.year - year < 10) {
                                      return AppLocalizations.of(context)!
                                          .birthYearInvalid;
                                    }
                                  } catch (_) {
                                    return AppLocalizations.of(context)!
                                        .dateInvalid;
                                  }

                                  return null; // ✅ valid
                                },
                              )
                            ],
                          ),
                          15.hb,

                          // Location Field
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomTextFormField(
                                controller: locationController,
                                hintText:
                                    AppLocalizations.of(context)!.location,
                                keyboardType: TextInputType.text,
                                prefixIcon: Padding(
                                  padding:
                                      EdgeInsets.only(left: 12.w, right: 5.w),
                                  child: Icon(
                                    TablerIcons.map_pin,
                                    color: theme.primaryText,
                                    size: 16.sp,
                                  ),
                                ),
                                validator: (v) {
                                  if (v?.isEmpty ?? true) {
                                    return AppLocalizations.of(context)!
                                        .locationRequired;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                          32.hb,

                          // Save Button
                          AppFilledButton(
                            text: AppLocalizations.of(context)!.saveChanges,
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                updateProfile();
                              }
                            },
                          ),
                          20.hb,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
