import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/colors.dart';

class LicenseDetails extends StatelessWidget {
  const LicenseDetails({
    required this.attorneyName,
    required this.attorneyProfile,
    required this.licenseNum,
    required this.state,
    required this.issueDate,
    required this.submissionDate,
    super.key,
    this.onTap,
  });
  final String attorneyName;
  final String attorneyProfile;
  final String licenseNum;
  final String state;
  final String issueDate;
  final String submissionDate;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                attorneyName,
                style: textTheme.titleLarge,
              ),
              Text(
                licenseNum,
                style: textTheme.titleLarge,
              ),
              Text(
                state,
                style: textTheme.titleLarge,
              ),
              Text(
                issueDate,
                style: textTheme.titleLarge,
              ),
              SizedBox(height: 16.h),
              Text(
                'Submission Date: $submissionDate',
                style: textTheme.bodyLarge
                    ?.copyWith(color: LegalReferralColors.charcoalgrey500),
              ),
            ],
          ),
          CircleAvatar(
            radius: 36.h,
            backgroundImage: AssetImage(
              attorneyProfile,
            ),
          ),
        ],
      ),
    );
  }
}
