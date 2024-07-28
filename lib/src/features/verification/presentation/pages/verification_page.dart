import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/common_widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/dynamic_width_util.dart';
import 'package:legal_referral_admin/src/features/verification/presentation/widgets/license_approve.dart';
import 'package:legal_referral_admin/src/features/verification/presentation/widgets/license_details.dart';

class VerificationPage extends StatelessWidget {
  const VerificationPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'verificationPage';
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return RootLayout(
      bodyRatio: DynamicWidthUtil.getPartitionWidth(context),
      currentIndex: currentIndex,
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
            builder: (context) => Scaffold(
              backgroundColor: LegalReferralColors.backgroundWhite255,
              appBar: AppBar(
                title: Text(
                  'Verification',
                  style: textTheme.displaySmall,
                ),
                bottom: PreferredSize(
                  preferredSize: Size.zero,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Row(
                      children: [
                        CustomChip(
                          isSelected: true,
                          label: 'Pending',
                          onTap: () {},
                        ),
                        SizedBox(width: 8.w),
                        CustomChip(
                          isSelected: false,
                          label: 'Approved',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              body: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                shrinkWrap: true,
                itemCount: 2,
                itemBuilder: (BuildContext context, int index) =>
                    const LicenseDetails(
                  attorneyName: 'Satyam Chourasia',
                  licenseNum: '32ZAG34',
                  state: 'Madhya Pradesh',
                  issueDate: '02/03/2012',
                  submissionDate: '18/07/2024',
                  attorneyProfile: IconStringConstants.avatarPlaceholder,
                ),
                separatorBuilder: (context, index) => const Divider(
                  color: LegalReferralColors.lightGreyShade10,
                ),
              ),
            ),
          ),
        },
      ),
      secondaryBody: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => Scaffold(
              backgroundColor: LegalReferralColors.dustyWhite,
              appBar: AppBar(
                backgroundColor: LegalReferralColors.dustyWhite,
                title: Text(
                  'Details',
                  style: textTheme.displaySmall,
                ),
              ),
              body: LicenseApprove(
                attorneyName: 'attorneyName',
                attorneyProfile: 'attorneyProfile',
                licenseNum: 'licenseNum',
                state: 'state',
                issueDate: 'issueDate',
                onApprove: () {},
                onReject: () {},
              ),
            ),
          ),
        },
      ),
    );
  }
}
