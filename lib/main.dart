import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/firebase_options.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/router/router.dart';
import 'package:legal_referral_admin/src/core/theme/theme.dart';

Future<void> main() async {
  // await dotenv.load(fileName: 'assets/.env');
  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  AppLogger.init();
  Bloc.observer = const SimpleBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();
    return ScreenUtilInit(
      // designSize: const Size(375, 812),
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Legal Referral',
          themeMode: ThemeMode.light,
          theme: LegalReferralTheme.lightTheme,
          routerConfig: appRouter.router,
        );
      },
    );
  }
}
