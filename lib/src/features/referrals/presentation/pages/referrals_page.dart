import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/referrals/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class ReferralsPage extends StatefulWidget {
  const ReferralsPage({
    required this.currentIndex,
    super.key,
  });
  final int currentIndex;
  static const String name = 'ReferralsPage';

  @override
  State<ReferralsPage> createState() => _ReferralsPageState();
}

class _ReferralsPageState extends State<ReferralsPage> {
  final _referralsBloc = getIt<ReferralsBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReferralsBloc, ReferralsState>(
      bloc: _referralsBloc,
      listener: (context, state) {
        if (state.status == ReferralsStatus.failure) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? '',
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        return Row(
          children: [
            Expanded(
              child: LawyersList(
                referralsBloc: _referralsBloc,
              ),
            ),
            const VerticalDivider(),
            Expanded(
              child: ReferralsList(
                referralsBloc: _referralsBloc,
              ),
            ),
            const VerticalDivider(),
            Expanded(
              child: ReferralDetails(
                referralsBloc: _referralsBloc,
              ),
            ),
          ],
        );
      },
    );
  }
}
