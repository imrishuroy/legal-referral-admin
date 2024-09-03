import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class LicenseVerificationPage extends StatefulWidget {
  const LicenseVerificationPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'VerificationPage';

  @override
  State<LicenseVerificationPage> createState() =>
      _LicenseVerificationPageState();
}

class _LicenseVerificationPageState extends State<LicenseVerificationPage> {
  final _verificationBloc = getIt<VerificationBloc>();

  @override
  void initState() {
    _verificationBloc.add(
      FetchLicenseUnverifiedUsers(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerificationBloc, VerificationState>(
      bloc: _verificationBloc,
      listener: (context, state) {
        if (state.status == LicenseVerificationStatus.failure) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? 'something went wrong',
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: LegalReferralColors.backgroundWhite255,
          body: Row(
            children: [
              Expanded(
                child: LicenseVerificationUsers(
                  verificationBloc: _verificationBloc,
                ),
              ),
              const VerticalDivider(),
              Expanded(
                flex: 2,
                child: LicenseVerificationDetails(
                  verificationBloc: _verificationBloc,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
