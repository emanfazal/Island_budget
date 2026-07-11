import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/features/profile/presentation/providers/language_provider.dart';
import 'package:spender/firebase_options.dart';
import 'package:spender/helpers/persistence/persistence_helper.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/providers/all_providers.dart';
import 'package:spender/util/router/router.dart';

final navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  configureDependencies();
  await sl<PersistenceHelper>().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return const ProviderApp();
      },
    );
  }
}

class ProviderApp extends StatefulWidget {
  const ProviderApp({super.key});

  @override
  State<ProviderApp> createState() => _ProviderAppState();
}

class _ProviderAppState extends State<ProviderApp> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setPadding(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AllProviders.providers,
      child: Consumer<LanguageProvider>(
        builder: (context, provider, child) {
          if (provider.locale == null) {
            provider.getLanguageCode();
          }
          final locale = provider.locale;
          return MaterialApp.router(
            locale: locale,
            title: 'Spender',
            supportedLocales: const [Locale('ar'), Locale('en')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            debugShowCheckedModeBanner: false,
            routerConfig: router,
          );
        },
      ),
    );
  }
}

///[Commands]
///rm -rf ios/Pods; rm ios/Podfile.lock; rm -rf ios/.symlinks; rm pubspec.lock; rm -rf build
/// flutter clean; rm -rf ios/Pods; rm ios/Podfile.lock; rm -rf ios/.symlinks; rm pubspec.lock; rm -rf build; flutter pub get; cd ios; pod install --repo-update; cd ..

/// dart run build_runner watch --delete-conflicting-outputs

/// dart run artisan init
/// flutter pub run build_runner watch --delete-conflicting-outputs
/// dart run artisan make:model user on auth
/// dart run artisan make:usecase login on auth --remote
/// dart run artisan make:usecase save_token on auth --local
/// dart run artisan assets
/// mkdir -p lib/features/departments/{data,domain,presentation/{providers,views,widgets}}

// powershell command
//  New-Item -ItemType Directory -Force -Path `
//  "lib/features/goals/data", `
//  "lib/features/goals/domain", `
//  "lib/features/goals/presentation/providers", `
//  "lib/features/goals/presentation/views", `
//  "lib/features/goals/presentation/widgets"
