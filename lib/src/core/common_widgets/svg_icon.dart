import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class SvgIcon extends StatelessWidget {
  const SvgIcon({
    required this.icon,
    super.key,
    this.size = 24,
    this.iconColor = LegalReferralColors.darkGrey400,
  });
  final double size;
  final Color iconColor;
  final String icon;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      height: size.h,
      width: size.w,
      icon,
      colorFilter: ColorFilter.mode(
        iconColor,
        BlendMode.srcIn,
      ),
    );
  }
}
