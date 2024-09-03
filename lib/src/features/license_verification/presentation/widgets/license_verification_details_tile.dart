import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';

class LicenseVerificationDetailsTile extends StatelessWidget {
  const LicenseVerificationDetailsTile({
    required this.tab,
    required this.user,
    required this.onApprove,
    required this.onReject,
    super.key,
  });

  final LicenseVerificationTab tab;
  final LicenseVerificationUser? user;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final name = '${user?.firstName} ${user?.lastName}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Name as in license:',
              style: textTheme.bodyLarge
                  ?.copyWith(color: LegalReferralColors.charcoalgrey500),
            ),
            const Spacer(),
            Text(
              name,
              style: textTheme.bodyLarge,
            ),
          ],
        ),
        SizedBox(
          height: 8.h,
        ),
        Row(
          children: [
            Text(
              'License number:',
              style: textTheme.bodyLarge?.copyWith(
                color: LegalReferralColors.charcoalgrey500,
              ),
            ),
            const Spacer(),
            Text(
              user?.licenseNumber ?? '',
              style: textTheme.bodyLarge,
            ),
          ],
        ),
        SizedBox(
          height: 8.h,
        ),
        Row(
          children: [
            Text(
              'State:',
              style: textTheme.bodyLarge?.copyWith(
                color: LegalReferralColors.charcoalgrey500,
              ),
            ),
            const Spacer(),
            Text(
              user?.issueState ?? '',
              style: textTheme.bodyLarge,
            ),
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
            Text(
              DateTimeUtil.getFormattedDate(user?.issueDate),
              style: textTheme.bodyLarge,
            ),
          ],
        ),
        SizedBox(
          height: 24.h,
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: SizedBox(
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
                if (tab == LicenseVerificationTab.pending)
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
        ),
      ],
    );
  }
}
