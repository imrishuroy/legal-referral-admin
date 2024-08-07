import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/auth/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  static const String name = 'SignInPage';

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _authBloc = getIt<AuthBloc>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (context, state) {
        if (state.status == AuthStatus.failure) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? 'Something went Wrong',
            type: ToastificationType.error,
          );
        } else if (state.status == AuthStatus.signedIn) {
          context.goNamed(LicenseVerificationPage.name);
        }
      },
      builder: (context, state) {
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
                        SignInForm(
                          authenticationBloc: _authBloc,
                        ),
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
                builder: (context) => Scaffold(
                  backgroundColor: LegalReferralColors.backgroundWhite255,
                  body: SignInForm(
                    authenticationBloc: _authBloc,
                  ),
                ),
              ),
            },
          ),
        );
      },
    );
  }
}
