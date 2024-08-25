import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class UserSetting extends StatelessWidget {
  const UserSetting({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Permissions', style: textTheme.headlineSmall),
          SizedBox(height: 12.h),
          ListTile(
            title: Text('Verify Attorneys', style: textTheme.titleMedium),
            trailing: CustomSwitch(
              value: true,
              onChanged: (bool value) {},
            ),
            tileColor: LegalReferralColors.backgroundWhite255,
          ),
          SizedBox(height: 1.h),
          ListTile(
            title: Text('Alter FAQ’s', style: textTheme.titleMedium),
            trailing: CustomSwitch(
              value: true,
              onChanged: (bool value) {},
            ),
            tileColor: LegalReferralColors.backgroundWhite255,
          ),
          SizedBox(height: 1.h),
          ListTile(
            title: Text(
              'Alter Advertisement ',
              style: textTheme.titleMedium,
            ),
            trailing: CustomSwitch(
              value: true,
              onChanged: (bool value) {},
            ),
            tileColor: LegalReferralColors.backgroundWhite255,
          ),
          SizedBox(height: 12.h),
          ListTile(
            title: Text('Delete  User', style: textTheme.titleMedium),
            tileColor: LegalReferralColors.backgroundWhite255,
          ),
        ],
      ),
    );
  }
}
