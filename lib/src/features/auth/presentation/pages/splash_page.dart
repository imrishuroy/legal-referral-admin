import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/features/auth/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  static const name = 'SplashPage';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final _authBloc = getIt<AuthBloc>();

  @override
  void initState() {
    _authBloc.add(AuthInitialized());

    final token = SharedPrefs.getToken();
    if (token != null) {
      context.goNamed(LicenseVerificationPage.name);
    } else {
      context.goNamed(SignInPage.name);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LegalReferralColors.primaryBackground,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 10,
            child: Center(
              child: SizedBox(
                height: 239.h,
                width: 239.w,
                child: SvgPicture.asset(
                  IconStringConstants.legalReferralLogo,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Access attorney referral network nationwide',
              style: TextStyle(
                fontSize: 14.h,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
