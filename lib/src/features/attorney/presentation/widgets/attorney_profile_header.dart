import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

class AttorneyProfileHeader extends StatelessWidget {
  const AttorneyProfileHeader({
    required this.attorneyProfile,
    super.key,
    this.isCurrentUser = false,
  });

  final AttorneyProfile? attorneyProfile;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: Stack(
        children: [
          _UserBannerWidget(
            bannerUrl: attorneyProfile?.bannerUrl,
            onTapEdit: () {},
            isCurrentUser: isCurrentUser,
          ),
          if (isCurrentUser)
            Positioned(
              right: 16.w,
              top: 148.h,
              child: CustomIconButton(
                onTap: () {},
                icon: SvgPicture.asset(
                  IconStringConstants.editIcon,
                ),
              ),
            ),
          Positioned(
            top: 61.h,
            left: 16.w,
            child: _UserAvatarWidget(
              avatarUrl: attorneyProfile?.avatarUrl,
              onTapEdit: () {},
              isCurrentUser: isCurrentUser,
            ),
          ),
        ],
      ),
    );
  }
}

class _UserBannerWidget extends StatelessWidget {
  const _UserBannerWidget({
    required this.bannerUrl,
    required this.onTapEdit,
    required this.isCurrentUser,
  });

  final String? bannerUrl;
  final VoidCallback onTapEdit;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomNetworkImage(
          imageUrl: bannerUrl,
          height: 140.h,
          width: double.infinity,
        ),
        if (isCurrentUser)
          Positioned(
            right: 16.w,
            top: 16.h,
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: LegalReferralColors.containerWhite500,
              ),
              padding: const EdgeInsets.all(8),
              child: CustomIconButton(
                onTap: onTapEdit,
                icon: SvgPicture.asset(
                  IconStringConstants.editIcon,
                  height: 20.h,
                  width: 20.w,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _UserAvatarWidget extends StatelessWidget {
  const _UserAvatarWidget({
    required this.avatarUrl,
    required this.onTapEdit,
    required this.isCurrentUser,
  });

  final String? avatarUrl;
  final VoidCallback onTapEdit;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: LegalReferralColors.containerWhite500,
              width: 2.w,
            ),
          ),
          child: CustomAvatar(
            imageUrl: avatarUrl,
            radius: 78.r,
          ),
        ),
        if (isCurrentUser)
          Positioned(
            right: 8.w,
            bottom: 2.h,
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: LegalReferralColors.containerWhite500,
              ),
              padding: const EdgeInsets.all(8),
              child: CustomIconButton(
                onTap: onTapEdit,
                icon: SvgPicture.asset(
                  IconStringConstants.editIcon,
                  height: 20.h,
                  width: 20.w,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
