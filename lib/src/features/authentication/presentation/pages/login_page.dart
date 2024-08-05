import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:legal_referral_admin/src/features/authentication/presentation/widgets/login_cred_widget.dart';
import 'package:legal_referral_admin/src/features/verification/presentation/pages/verification_page.dart';
import 'package:toastification/toastification.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String name = 'loginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _authBloc = getIt<AuthenticationBloc>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
      bloc: _authBloc,
      listener: (context, state) {
        if (state.authenticationStatus ==
            AuthenticationStatus.unauthenticated) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? 'Something went Wrong',
            type: ToastificationType.error,
          );
        } else {
          context.go(VerificationPage.name);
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
                         LoginCredWidget(authenticationBloc: _authBloc,),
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
                builder: (context) =>  Scaffold(
                  backgroundColor: LegalReferralColors.backgroundWhite255,
                  body: LoginCredWidget(authenticationBloc: _authBloc,),
                ),
              ),
            },
          ),
        );
      },
    );
  }
}
