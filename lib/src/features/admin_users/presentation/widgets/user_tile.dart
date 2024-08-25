import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class UserTile extends StatelessWidget {
  const UserTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      shrinkWrap: true,
      itemCount: 1,
      itemBuilder: (BuildContext context, int index) => ListTile(
        selected: true,

        selectedTileColor: LegalReferralColors.tileFocus,
        // autofocus: true,
        splashColor: LegalReferralColors.lightBlueShade40,
        hoverColor: LegalReferralColors.transparent,
        onTap: () {},
        leading: CircleAvatar(
          radius: 22.h,
          backgroundImage: const AssetImage(
            IconStringConstants.avatarPlaceholder,
          ),
        ),
        title: Text(
          'name',
          style: textTheme.titleLarge,
        ),
        subtitle: Text(
          'subtitle',
          style: textTheme.bodyLarge
              ?.copyWith(color: LegalReferralColors.darkGrey400),
        ),
      ),
      separatorBuilder: (context, index) => const Divider(
        height: 0,
        color: LegalReferralColors.lightGreyShade10,
      ),
    );
  }
}
