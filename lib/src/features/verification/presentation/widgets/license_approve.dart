import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/common_widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class LicenseApprove extends StatelessWidget {
  const LicenseApprove({
    required this.attorneyName,
    required this.attorneyProfile,
    required this.licenseNum,
    required this.state,
    required this.issueDate,
    super.key,
    this.onReject,
    this.onApprove,
  });
  final String attorneyName;
  final String attorneyProfile;
  final String licenseNum;
  final String state;
  final String issueDate;

  final Function()? onReject;
  final Function()? onApprove;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              Text(
                'Name as in license:',
                style: textTheme.bodyLarge
                    ?.copyWith(color: LegalReferralColors.charcoalgrey500),
              ),
              const Spacer(),
              Text(attorneyName, style: textTheme.bodyLarge),
            ],
          ),
          SizedBox(
            height: 8.h,
          ),
          Row(
            children: [
              Text(
                'License number:',
                style: textTheme.bodyLarge
                    ?.copyWith(color: LegalReferralColors.charcoalgrey500),
              ),
              const Spacer(),
              Text(licenseNum, style: textTheme.bodyLarge),
            ],
          ),
          SizedBox(
            height: 8.h,
          ),
          Row(
            children: [
              Text(
                'State:',
                style: textTheme.bodyLarge
                    ?.copyWith(color: LegalReferralColors.charcoalgrey500),
              ),
              const Spacer(),
              Text(state, style: textTheme.bodyLarge),
            ],
          ),
          SizedBox(
            height: 8.h,
          ),
          Row(
            children: [
              Text(
                'Issue date:',
                style: textTheme.bodyLarge
                    ?.copyWith(color: LegalReferralColors.charcoalgrey500),
              ),
              const Spacer(),
              Text(issueDate, style: textTheme.bodyLarge),
            ],
          ),
          SizedBox(
            height: 24.h,
          ),
          SizedBox(
            width: 428.w,
            child: Row(
              children: [
                Expanded(
                  child: CustomOutlinedButton(
                    height: 49.h,
                    text: 'Reject',
                    onPressed: onReject,
                    textColor: LegalReferralColors.blue100,
                    borderColor: LegalReferralColors.blue100,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: CustomElevatedButton(
                    height: 49.h,
                    text: 'Approve',
                    onTap: onApprove,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
