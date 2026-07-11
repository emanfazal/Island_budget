import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/bottomNavbar/presentation/providers/bottom_navbar_provider.dart';
import 'package:spender/features/profile/domain/usecases/logout.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';

class LogoutProvider extends ChangeNotifier {
  Future<void> logout(BuildContext context) async {
    try {
      final logoutUsecase = sl<LogoutUsecase>();
      await logoutUsecase(LogoutUsecaseInput());
      if (!context.mounted) return;
      final btmProvider =
          Provider.of<BottomNavbarProvider>(context, listen: false);
      btmProvider.selectTab(context: context, tab: HomeTabs.home);
      GoRouter.of(context).go(RoutePaths.welcome);
      dismissLoading();
    } on MessageException {
      rethrow;
    }
  }
}
