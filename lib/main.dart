import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/core/router/router.dart';
import 'package:legal_referral_admin/src/core/theme/theme.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

Future<void> main() async {
  // await dotenv.load(fileName: 'assets/.env');
  WidgetsFlutterBinding.ensureInitialized();

  configureDependencies();
  getIt<Dio>().interceptors.addAll([
    AuthInterceptor(),
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
    ),
  ]);
  await SharedPrefs.init();

  const token =
      '''eyJhbGciOiJSUzI1NiIsImtpZCI6IjFkYmUwNmI1ZDdjMmE3YzA0NDU2MzA2MWZmMGZlYTM3NzQwYjg2YmMiLCJ0eXAiOiJKV1QifQ.eyJpc3MiOiJodHRwczovL3NlY3VyZXRva2VuLmdvb2dsZS5jb20vbGVnYWwtcmVmZXJyYWwtMmYzY2MiLCJhdWQiOiJsZWdhbC1yZWZlcnJhbC0yZjNjYyIsImF1dGhfdGltZSI6MTcyMjg3NTYyNCwidXNlcl9pZCI6IkRsUXJUQTM5cTdhSTh0d0xnbEtrbkZtV0RNRjIiLCJzdWIiOiJEbFFyVEEzOXE3YUk4dHdMZ2xLa25GbVdETUYyIiwiaWF0IjoxNzIyODc1NjI0LCJleHAiOjE3MjI4NzkyMjQsImVtYWlsIjoicmlzaHVrdW1hci5wcmluY2VAZ21haWwuY29tIiwiZW1haWxfdmVyaWZpZWQiOmZhbHNlLCJmaXJlYmFzZSI6eyJpZGVudGl0aWVzIjp7ImVtYWlsIjpbInJpc2h1a3VtYXIucHJpbmNlQGdtYWlsLmNvbSJdfSwic2lnbl9pbl9wcm92aWRlciI6InBhc3N3b3JkIn19.iMHN_4lQT0gdWwHmA9I7P9yxooyuEQ82JnFxeFXCYzdQzttafCfPAyPf_DFnCFLEGn-L7VOfxG464r15oIGoz343H8u2ybg3b25xPa0Ufi5MpXqqW5WgVmDY1S6yeDO4iWUARDJETQ2a2XvaLf4fLHZovKsLlSdl1SU0bxOhccYDJ7MLqDwdlyN4UhCtBjHzxrgRnpYDzlflAKYLVHPwUBwUvT1E1rBbJjFPysADYEU82xgeiiHTvgDZgSKDCcw-8HvPqvA5XGgzzU8tEmOa8hybdFp6j912yTcyVMhNY8n0Wk5q_KXB_sfrDF7dhl-j_4cJ9QI8hNP4nuE4zUyAmA''';

  await SharedPrefs.setToken(token: token);

  //await SharedPrefs.clear();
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
