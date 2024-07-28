import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class CustomChip extends StatelessWidget {
  const CustomChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 33.h,
        child: Chip(
          visualDensity: const VisualDensity(vertical: -4),
          label: Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: isSelected
                      ? LegalReferralColors.blue100
                      : LegalReferralColors.darkGrey400,
                ),
          ),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(64.r),
            side: BorderSide(
              color: isSelected
                  ? LegalReferralColors.blue100
                  : LegalReferralColors.darkGrey400,
            ),
          ),
          labelPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
