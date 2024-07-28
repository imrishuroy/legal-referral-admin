import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/features/authentication/presentation/widgets/login_cred_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String name = 'loginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.small: SlotLayout.from(
            key: const Key('Mobile'),
            builder: (context) => const Scaffold(
              body: Center(
                child: Text('Layout Not supported!'),
              ),
            ),
          ),
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    SvgPicture.asset(
                      IconStringConstants.legalReferralLogo,
                      height: 390.h,
                      width: 390.w,
                    ),
                    SizedBox(height: 50.h),
                    const LoginCredWidget(),
                  ],
                ),
              ),
            ),
          ),
          Breakpoints.large: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => Scaffold(
              body: ColoredBox(
                color: LegalReferralColors.dustyWhite,
                child: Center(
                  child: SvgPicture.asset(
                    IconStringConstants.legalReferralLogo,
                    height: 390.h,
                    width: 390.w,
                  ),
                ),
              ),
            ),
          ),
        },
      ),
      secondaryBody: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.large: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => const Scaffold(
              backgroundColor: LegalReferralColors.backgroundWhite255,
              body: LoginCredWidget(),
            ),
          ),
        },
      ),
    );
  }
}
