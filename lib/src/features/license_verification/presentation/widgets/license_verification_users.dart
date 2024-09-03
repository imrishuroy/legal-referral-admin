import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class LicenseVerificationUsers extends StatefulWidget {
  const LicenseVerificationUsers({
    required this.verificationBloc,
    super.key,
  });

  final VerificationBloc verificationBloc;

  @override
  State<LicenseVerificationUsers> createState() =>
      _LicenseVerificationUsersState();
}

class _LicenseVerificationUsersState extends State<LicenseVerificationUsers> {
  @override
  void initState() {
    widget.verificationBloc.add(
      FetchLicenseUnverifiedUsers(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerificationBloc, VerificationState>(
      bloc: widget.verificationBloc,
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
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: 24.h,
            horizontal: 24.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Verification',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  CustomChip(
                    isSelected:
                        state.currentTab == LicenseVerificationTab.pending,
                    label: 'Pending',
                    onTap: () => widget.verificationBloc.add(
                      const VerificationTabChanged(
                        tab: LicenseVerificationTab.pending,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  CustomChip(
                    isSelected:
                        state.currentTab == LicenseVerificationTab.approved,
                    label: 'Approved',
                    onTap: () => widget.verificationBloc.add(
                      const VerificationTabChanged(
                        tab: LicenseVerificationTab.approved,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              VerificationUsersList(
                verificationBloc: widget.verificationBloc,
                onUserSelected: (index) {
                  widget.verificationBloc.add(
                    UserSelected(index: index),
                  );
                },
                currentTab: state.currentTab,
              ),
            ],
          ),
        );
      },
    );
  }
}
