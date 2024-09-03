import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/features/referrals/presentation/presentation.dart';

class ReferralDetails extends StatelessWidget {
  const ReferralDetails({
    required this.referralsBloc,
    super.key,
  });

  final ReferralsBloc referralsBloc;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return BlocBuilder<ReferralsBloc, ReferralsState>(
      bloc: referralsBloc,
      builder: (context, state) {
        if (state.status == ReferralsStatus.success &&
            state.selectedReferral != null) {
          final project = state.selectedReferral;
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.h,
              vertical: 24.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ReferralCard(
                  onTap: () {},
                  project: project,
                  showTitle: false,
                ),
                SizedBox(height: 8.h),
                const Divider(),
                SizedBox(height: 8.h),
                Text(
                  project?.title ?? '',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: 8.h),
                Text(
                  project?.description ?? '',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          );
        }
        return SizedBox(
          width: width / 3 - 16.h,
          child: Center(
            child: Text(
              'Select a referral to view details',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        );
      },
    );
  }
}
