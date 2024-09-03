import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';

class LicenseVerificationUserTile extends StatelessWidget {
  const LicenseVerificationUserTile({
    required this.onTap,
    required this.user,
    super.key,
  });

  final VoidCallback onTap;
  final LicenseVerificationUser? user;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final name = '${user?.firstName} ${user?.lastName}';

    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                user?.licenseNumber ?? '',
                style: textTheme.bodyLarge,
              ),
              Text(
                user?.issueState ?? '',
                style: textTheme.bodyLarge,
              ),
              Text(
                DateTimeUtil.getFormattedDate(user?.issueDate),
                style: textTheme.bodyLarge,
              ),
              SizedBox(height: 16.h),
              Text(
                'Submission Date: '
                '${DateTimeUtil.getFormattedDate(user?.joinDate)}',
                style: textTheme.bodyLarge
                    ?.copyWith(color: LegalReferralColors.charcoalgrey500),
              ),
            ],
          ),
          CircleAvatar(
            radius: 36.h,
            backgroundImage: NetworkImage(
              user?.avatarUrl ?? IconStringConstants.avatarRemotePlaceholder,
            ),
          ),
        ],
      ),
    );
  }
}
