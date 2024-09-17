import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/svg_icon.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';
import 'package:url_launcher/url_launcher.dart';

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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Details',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            TextButton.icon(
              onPressed: () => _launchUrl(user?.licenseUrl),
              label: const Padding(
                padding: EdgeInsets.only(right: 8),
                child: Text('View License'),
              ),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  vertical: 8.h,
                ),
                splashFactory: NoSplash.splashFactory,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              icon: Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: const SvgIcon(
                  icon: IconStringConstants.file,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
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

  Future<void> _launchUrl(String? url) async {
    if (url == null || Uri.tryParse(url) == null) {
      return;
    }

    final uri = Uri.parse(url);
    try {
      await launchUrl(uri);
    } catch (error) {
      AppLogger.error('Error launching url: $error');
    }
  }
}
