import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legal_referral_admin/src/core/common_widgets/root_layout.dart';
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
        return RootLayout(
          bodyRatio: 0.65,
          currentIndex: widget.currentIndex,
          body: SlotLayout(
            config: <Breakpoint, SlotLayoutConfig>{
              Breakpoints.small: SlotLayout.from(
                key: const Key('Mobile'),
                builder: (context) => const Center(
                  child: Text('Layout Not supported!'),
                ),
              ),
              Breakpoints.mediumAndUp: SlotLayout.from(
                key: const Key('Tablet'),
                builder: (context) => Row(
                  children: [
                    LawyersList(
                      referralsBloc: _referralsBloc,
                    ),
                    const VerticalDivider(),
                    ReferralsList(
                      referralsBloc: _referralsBloc,
                    ),
                    const VerticalDivider(),
                  ],
                ),
              ),
            },
          ),
          secondaryBody: SlotLayout(
            config: <Breakpoint, SlotLayoutConfig>{
              Breakpoints.large: SlotLayout.from(
                key: const Key('Tablet'),
                builder: (context) => ReferralDetails(
                  referralsBloc: _referralsBloc,
                ),
              ),
            },
          ),
        );
      },
    );
  }
}
