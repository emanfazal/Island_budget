import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/features/profile/presentation/providers/feed_back_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class SendFeedbackView extends StatefulWidget {
  const SendFeedbackView({super.key});

  @override
  State<SendFeedbackView> createState() => _SendFeedbackViewState();
}

class _SendFeedbackViewState extends State<SendFeedbackView> {
  final _formKey = GlobalKey<FormState>();
  final _feedbackController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _feedbackController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> sendFeedback() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<FeedBackProvider>(context, listen: false);
      await provider.sendFeedback(_feedbackController.text);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.feedbackSentSuccessfully,
          color: theme.success);
      if (!mounted) return;
      GoRouter.of(context).pop();
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        _focusNode.unfocus();
      },
      child: Scaffold(
        backgroundColor: theme.secondaryBackground,
        appBar: AppBar(
          backgroundColor: theme.secondaryBackground,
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
            text: AppLocalizations.of(context)!.feedback,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: AppLocalizations.of(context)!.sendFeedback,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.primaryText,
                        ),
                        8.hb,
                        AppText(
                          text:
                              AppLocalizations.of(context)!.feedbackDescription,
                          fontSize: 14.sp,
                          color: theme.secondaryText,
                        ),
                      ],
                    ),
                    24.hb,

                    // Feedback Form
                    Form(
                      key: _formKey,
                      child: CustomTextFormField(
                        keyboardType: TextInputType.multiline,
                        controller: _feedbackController,
                        maxLines: 10,
                        minLine: 3,
                        hintText:
                            AppLocalizations.of(context)!.typeYourFeedback,
                        validator: (v) {
                          if (v?.isEmpty ?? true) {
                            return AppLocalizations.of(context)!
                                .feedbackRequired;
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Submit Button Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10.r,
                    offset: Offset(0, -4.h),
                    spreadRadius: 2.r,
                  ),
                ],
              ),
              child: Consumer<FeedBackProvider>(
                builder: (context, provider, child) => AppFilledButton(
                  text: AppLocalizations.of(context)!.submitFeedback,
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      sendFeedback();
                    }
                  },
                  textColor: theme.primaryText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
