import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';

class LicenseVerificationDetails extends StatefulWidget {
  const LicenseVerificationDetails({
    required this.verificationBloc,
    super.key,
  });

  final VerificationBloc verificationBloc;

  @override
  State<LicenseVerificationDetails> createState() =>
      _LicenseVerificationDetailsState();
}

class _LicenseVerificationDetailsState
    extends State<LicenseVerificationDetails> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationBloc, VerificationState>(
      bloc: widget.verificationBloc,
      builder: (context, state) {
        if (state.status == LicenseVerificationStatus.loading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        final selectedIndex = state.selectedIndex;
        final selectedTab = state.currentTab;
        final usersList = selectedTab == LicenseVerificationTab.pending
            ? state.unverifiedUsers
            : state.verifiedUsers;
        if (usersList.isEmpty) {
          return Center(
            child: Text(
              'No user found',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          );
        }
        final user = usersList[selectedIndex];
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: 20.w,
            horizontal: 24.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Details',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: 16.h),
              LicenseVerificationDetailsTile(
                tab: selectedTab,
                user: user,
                onApprove: () {
                  final userId = user?.userId;
                  if (userId != null) {
                    widget.verificationBloc.add(
                      LicenseApproved(userId: userId),
                    );
                  }
                },
                onReject: () {
                  final userId = user?.userId;
                  if (userId != null) {
                    widget.verificationBloc.add(
                      LicenseRejected(userId: userId),
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
